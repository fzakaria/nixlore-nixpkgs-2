From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Wed, 17 Aug 2022 09:46:10 +0000
Message-ID: <152160.rc947699491@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.753a83f7cd25@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.753a83f7cd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r947699491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -128,5 +128,11 @@ with lib;
> [...]
>        '';
>      };
> +
> +    clientMaxBodySize = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = "Set nginx location block client_max_body_size.";
> +    };

Why are we not using extraConfig?
