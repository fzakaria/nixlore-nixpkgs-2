From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: pretty-simple static cross build broken
Date: Thu, 17 Jun 2021 10:19:37 +0000
Message-ID: <124284.c863119003@nixpkgs.nixlore.dev>
In-Reply-To: <124284@nixpkgs.nixlore.dev>
References: <124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124284#issuecomment-863119003
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Still seems unrelated for me now that I gave it more thought.

Using
```sh
LC_ALL=C NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/830ef6422f643d5c639fd79bca834c726787ec51.tar.gz \
nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform-musl.pkgsStatic.haskellPackages.pretty-simple
```
I got this built.

Just for reference, current [master/nixos-unstable](https://github.com/NixOS/nixpkgs/commits/b0cf786b967590e577a63d6732dba656bb2fd25a) also builds
```sh
LC_ALL=C NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/b0cf786b967590e577a63d6732dba656bb2fd25a.tar.gz \
nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform-musl.pkgsStatic.haskellPackages.pretty-simple
```
