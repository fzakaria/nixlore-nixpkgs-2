From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add an option to disable BIOS boot
Date: Thu, 09 Mar 2023 16:10:03 +0000
Message-ID: <219351.rc1131260011@nixpkgs.nixlore.dev>
In-Reply-To: <219351.rc1125739743@nixpkgs.nixlore.dev>
References: <219351@nixpkgs.nixlore.dev> <219351.rc1125739743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219351#discussion_r1131260011
X-GitHub-Login: tie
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

Done, this change is now in separate commit.
