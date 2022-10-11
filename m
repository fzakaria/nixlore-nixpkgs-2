From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 11 Oct 2022 18:53:51 +0000
Message-ID: <192285.rc992676890@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc991293482@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc991293482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r992676890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,136 @@
> [...]
> +    hideSiteFavicon = true;
> +    postContentType = "text/markdown";
> +    showNavShortcuts = false;
> +  });;
> +in pkgs.runCommand "pleroma-fe" {
> +  nativeBuildInputs = with pkgs; [ jq ];
> +} ''
> +  cp -R --reflink=auto ${pkgs.akkoma-frontends.pleroma-fe} $out

I don't think that would make much of a difference.
