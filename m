From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 12:09:22 +0000
Message-ID: <222236.rc1146086816@nixpkgs.nixlore.dev>
In-Reply-To: <222236.rc1146084456@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev> <222236.rc1146084456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1146086816
X-GitHub-Login: aqrln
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

(I might be confused about terminology though, so feel free to ignore this if you think the description is correct)
