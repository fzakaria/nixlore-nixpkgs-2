From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.playwright: set meta.platforms
Date: Sat, 11 Feb 2023 23:34:13 +0000
Message-ID: <215873.c1426898914@nixpkgs.nixlore.dev>
In-Reply-To: <215873@nixpkgs.nixlore.dev>
References: <215873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215873#issuecomment-1426898914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/zdxjpar970s2z1sfslcqc0ca7l3lqapx-playwright-browsers-base.drv':
>          specified: sha256-KtCkLgDvaVRlbVyhqfiWcx3kSYpKfGP5/DH4FQnnU3w=
>             got:    sha256-TzprR95KHYBu9SruI4BgwCaqI7KKe3HuzgCO1A5YFiM=
> error: 1 dependencies of derivation '/nix/store/axb7gqw8hk3ca5fhi1wmryxix4v64k1j-playwright-browsers-1.27.1.drv' failed to build
> ```
> 
> for x86_64-darwin via [d0bf6d9](https://github.com/NixOS/nixpkgs/commit/d0bf6d9d630fa40f84bec9dc2047761d66116863)

Looks like macOS filesystem nondeterminacy.
cc @SuperSandro2000
