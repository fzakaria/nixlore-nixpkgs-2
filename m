From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Thu, 03 Aug 2023 22:54:55 +0000
Message-ID: <246897.c1664737414@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-1664737414
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only tested with `systemd-boot` and booted from both disks:
> ```nix
>    # Use the systemd-boot EFI boot loader.
>    boot.loader.systemd-boot.enable = true;
>    boot.loader.efi.canTouchEfiVariables = true;
> 
>   # https://github.com/NixOS/nixpkgs/pull/246897
>   boot.loader.systemd-boot.mirroredBoots = [
>     "/boot0"
>     "/boot4"
>   ];
> ```
> Any plans to incorporate this into `nixosTests`?
> 
> And what is the reason to rename `efiSysMountPoint`?

Renamed `efiSysMountPoint` because the name was no longer accurate to `boot.loader.efi.efiSysMountPoint `
