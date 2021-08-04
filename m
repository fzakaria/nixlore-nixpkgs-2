From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Wed, 04 Aug 2021 00:19:00 +0000
Message-ID: <132538.c892258199@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-892258199
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I don't think we can influence the linker they use anyways. 

Yeah, I don’t see a gold flag or such.
> I assume they always call plain `ld`.

Almost always, it seems.
https://github.com/NixOS/nixpkgs/blob/4643bd80bd4401046fcca0bc4e35f4c2e41082b4/pkgs/development/compilers/ghc/8.10.2-binary.nix#L240-L243
