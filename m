From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Sat, 14 Jan 2023 16:35:35 +0000
Message-ID: <184362.rc1070332447@nixpkgs.nixlore.dev>
In-Reply-To: <184362.rc989749836@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.rc989749836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r1070332447
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +      example = "/run/keys/firefly-iii-appkey";
> +      type = types.path;
> +    };
> +
> +    # PHP
> +    poolConfig = mkOption {
> +      type = with types; attrsOf (oneOf [ str int bool ]);
> +      default = {

@savyajha , done. Thanks!
