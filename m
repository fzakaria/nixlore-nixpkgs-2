From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add an option to disable BIOS boot
Date: Sun, 05 Mar 2023 21:44:05 +0000
Message-ID: <219351.rc1125739743@nixpkgs.nixlore.dev>
In-Reply-To: <219351.patch.905be9f8c5d0@nixpkgs.nixlore.dev>
References: <219351@nixpkgs.nixlore.dev> <219351.patch.905be9f8c5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219351#discussion_r1125739743
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -535,10 +535,17 @@ in
> [...]
> +      '';
> +    };
> +
>      isoImage.makeEfiBootable = mkOption {
>        default = false;
>        description = lib.mdDoc ''
> -        Whether the ISO image should be an efi-bootable volume.
> +        Whether the ISO image should be an EFI-bootable volume.

This is an unrelated change, please put it in another commit or drop it from this PR (otherwise it would mess the blame)
