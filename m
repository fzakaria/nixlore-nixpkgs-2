From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Tue, 06 Dec 2022 12:28:22 +0000
Message-ID: <188002.rc1040912042@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc1038982655@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc1038982655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1040912042
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -422,6 +469,14 @@ in
>          '';
>        };
>  
> +      recommendedBrotliSettings = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Enable recommended brotli settings.

Updated description.
