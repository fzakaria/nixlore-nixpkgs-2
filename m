From: "unbel13ver" <unbel13ver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/default.nix: add efiArch suffixes
Date: Tue, 27 Sep 2022 14:05:28 +0000
Message-ID: <193175.rc981293699@nixpkgs.nixlore.dev>
In-Reply-To: <193175.rc981262918@nixpkgs.nixlore.dev>
References: <193175@nixpkgs.nixlore.dev> <193175.rc981262918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193175#discussion_r981293699
X-GitHub-Login: unbel13ver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -431,19 +433,6 @@ let
>        fsck.vfat -vn "$out"
>      ''; # */
>  
> -  # Name used by UEFI for architectures.
> -  targetArch =
> -    if pkgs.stdenv.isi686 || config.boot.loader.grub.forcei686 then

Addressed, thanks for noticing!
