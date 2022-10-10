From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 10 Oct 2022 13:33:17 +0000
Message-ID: <192285.rc991294187@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r991294187
X-GitHub-Login: SuperSandro2000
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

Is there any advantage to first translating the json to nix instead of using json direct? Also why do we write this to the store first? We could directly inject that into jq.
