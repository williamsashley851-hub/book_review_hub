class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  private

  def after_sign_out_path_for(resource_or_scope)
    books_path
  end

  def record_not_found
    redirect_to books_path, alert: "We could not find what you were looking for."
  end
end