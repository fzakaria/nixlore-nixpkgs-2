From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 00:15:08 +0000
Message-ID: <249218.rc1295256593@nixpkgs.nixlore.dev>
In-Reply-To: <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1295256593
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -185,33 +188,25 @@ let
> [...]
> +      "800x1280"
>        "800x600"
>        "auto"
>      ]}
>  
> -    # Fonts can be loaded?
> -    # (This font is assumed to always be provided as a fallback by NixOS)
> -    if loadfont (\$root)/EFI/boot/unicode.pf2; then

is font loading getting removed because loading fonts breaks something, or because its useless, or because `with_fonts` check is somehow broken?
