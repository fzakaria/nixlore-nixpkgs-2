From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Wed, 09 Aug 2023 05:47:37 +0000
Message-ID: <241356.c1670712449@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1670712449
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can add `pkgs.coreutils` [here](https://github.com/NixOS/nixpkgs/blob/bcb02bd1a55d589a813013c9f30d5ae33ee4c09e/nixos/modules/installer/tools/tools.nix#L26)

I feel like I remember wanting to do this before and you insisted on using full paths like so `/nix/var/nix/profiles/system/sw/bin/rmdir` now I don't know what the reason was back then but maybe this applies here as well?
