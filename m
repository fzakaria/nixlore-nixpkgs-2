From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1-572-g26966134 -> 11.0
Date: Mon, 16 May 2022 12:32:20 +0000
Message-ID: <164600.c1127615139@nixpkgs.nixlore.dev>
In-Reply-To: <164600@nixpkgs.nixlore.dev>
References: <164600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164600#issuecomment-1127615139
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/hacj047x2i8m6v7w3a59w5wrnsahyc04-source.drv':
         specified: sha256-90Dx1gk2uqXUDHaaaQFMLHB9NAM2yBruGX1AD9OStVA=
            got:    sha256-DFu8Hm2gjpaIqx+MGnxsT77ecTa0XtwiXJABnE9AbiI=
```
and I also got a problem with the ./glibc-2.34-compat.patch
```
patching sources
applying patch /nix/store/9yb61256pdx1l412jghys3lid31j4hxm-glibc-2.34-compat.patch
patching file wrappers/dlsym.cpp
Hunk #1 FAILED at 34.
1 out of 1 hunk FAILED -- saving rejects to file wrappers/dlsym.cpp.rej
```
