From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 12:26:19 +0000
Message-ID: <222236.rc1146109591@nixpkgs.nixlore.dev>
In-Reply-To: <222236.rc1146084456@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.rc1146084456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1146109591
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -69,13 +43,32 @@ in
> [...]
>        };
>  
> +      optimizeForVeryHighDPI = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Optimize configuration for very high-density (>200 DPI) displays:
> +            - disable subpixel anti-aliasing

Please feel free to help by sending a PR or cleaning the situation in the further PR mentioned by @K900
