From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 07:59:24 +0000
Message-ID: <247245.c1666432121@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666432121
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nix-diff $(nix eval --raw ".?ref=staging#pkgsCross.aarch64-multiplatform.python3Packages.cryptography.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.python3Packages.cryptography.drvPath")` looks completely fine
> 
> What do you mean by "completely fine"? I still see the same diff that I posted here:
> 
> [#245475 (comment)](https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1654940877)

![image](https://github.com/NixOS/nixpkgs/assets/56650223/b9c14c0d-dbb5-4a29-ba71-202791e9d5dc)

yep looks like it should
