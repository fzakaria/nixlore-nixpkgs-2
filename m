From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Tue, 08 Aug 2023 14:49:45 +0000
Message-ID: <241356.c1669771117@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1669771117
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `pkgs.coreutils` [here](https://github.com/NixOS/nixpkgs/blob/bcb02bd1a55d589a813013c9f30d5ae33ee4c09e/nixos/modules/installer/tools/tools.nix#L26)
