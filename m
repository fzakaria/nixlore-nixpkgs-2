From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 11 Oct 2022 15:26:58 +0000
Message-ID: <192285.rc992475664@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc991294187@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc991294187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r992475664
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,136 @@
> [...]
> +    replyVisibility = "following";
> +    webPushHideIfCW = true;
> +    hideScopeNotice = true;
> +    renderMisskeyMarkdown = false;
> +    hideSiteFavicon = true;
> +    postContentType = "text/markdown";
> +    showNavShortcuts = false;
> +  });;

I copied this from another user without giving it too much thought. But I agree that writing the JSON to the store first is unnecessary – I suspect that the original author was unfamiliar with `passAsFile`. I personally feel that writing an attribute set is somewhat more comfortable than a string of JSON.
