From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Sun, 12 Mar 2023 13:54:13 +0000
Message-ID: <194594.rc1133260007@nixpkgs.nixlore.dev>
In-Reply-To: <194594.rc1125434036@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev> <194594.rc1125434036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#discussion_r1133260007
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -12,11 +12,11 @@ with lib;
> [...]
>  
>  
> -    # Grayscale anti-aliasing for fonts
> -    fonts.fontconfig.antialias = mkDefault true;
> -    fonts.fontconfig.subpixel = {
> -      rgba = mkDefault "none";
> -      lcdfilter = mkDefault "none";
> +    # Disable font anti-aliasing, hinting, and sub-pixel rendering by default

No needed if it comes from us somewhat, I thought there was a proper fontconfig page somewhere on this, let's mark it resolved
