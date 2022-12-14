From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Wed, 14 Dec 2022 17:49:07 +0000
Message-ID: <188002.rc1048781854@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc1047831416@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc1047831416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1048781854
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -422,6 +469,15 @@ in
> [...]
>        };
>  
> +      recommendedBrotliSettings = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Enable recommended brotli settings. Required add the brotli module to
> +          services.nginx.additionalModules.

Thanks, fixed.
