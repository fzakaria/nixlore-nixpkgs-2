From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.forcei686 fails when used in a flake
Date: Wed, 10 Mar 2021 04:03:46 +0000
Message-ID: <113581.c794837473@nixpkgs.nixlore.dev>
In-Reply-To: <113581@nixpkgs.nixlore.dev>
References: <113581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113581#issuecomment-794837473
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Error is thrown in [stage.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/stage.nix#L181-L193).
- grub.forcei686 [seems to](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/loader/grub/grub.nix#L13) do the [pkgs.pkgsi686Linux dance](https://nixos.wiki/wiki/Packaging/32bit_Applications) correctly.
- Only happens with /etc/nixos/flake.nix

I am new here. What am I missing? :)
