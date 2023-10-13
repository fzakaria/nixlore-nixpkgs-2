From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Fri, 13 Oct 2023 06:15:18 +0000
Message-ID: <255776.rc1357809787@nixpkgs.nixlore.dev>
In-Reply-To: <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev> <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#discussion_r1357809787
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -503,6 +533,62 @@ in
> [...]
> +              add_header Cache-Control "public";
> +              expires 7d;
> +            '';
> +          };
> +          # Assets, scripts and styles from skins and extensions
> +          "~ ^/w/(skins|extensions)/.+\\.(css|js|gif|jpg|jpeg|png|svg|wasm|ttf|woff|woff2)$" = {
> +            tryFiles = "$uri =404";
> +            extraConfig = ''

Same here.
