module Admin::Cms::ArticlesHelper

  def article_status(article)
    h = {
        "published" => "success",
        "removed" => "danger",
        "pending" => "warning",
        "draft" => "info"
    }

    "<span class='badge text-bg-#{h.fetch(article.status, "secondary")}'>#{article.status}</span>".html_safe
  end

end
