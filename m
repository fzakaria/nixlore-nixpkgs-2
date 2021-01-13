From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: disable tests when cross-compiling
Date: Wed, 13 Jan 2021 08:12:50 +0000
Message-ID: <109241.c759281798@nixpkgs.nixlore.dev>
In-Reply-To: <109241@nixpkgs.nixlore.dev>
References: <109241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109241#issuecomment-759281798
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when doing emulation through qemu/binfmt

Do you use an overlay to perform emulation? Because by default we don't.

```
$ nix build nixpkgs#pkgsCross.aarch64-multiplatform.python3.pkgs.zeroconf
$ nix flake info nixpkgs
Resolved URL:  github:NixOS/nixpkgs
Locked URL:    github:NixOS/nixpkgs/2cc958d764055e309c763a93d97c874f8ae3746d
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/wq32lx9dh859ibc47qkzxrrkwsfkqdf6-source
Revision:      2cc958d764055e309c763a93d97c874f8ae3746d
Last modified: 2021-01-13 09:00:33
