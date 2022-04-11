From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Mon, 11 Apr 2022 01:33:51 +0000
Message-ID: <168113.c1094454646@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094454646
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way @sternenseemann, I'm using the [Gentoo bootstrapping binaries](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-lang/ghc/ghc-8.10.6.ebuild) for ghc-8.6.5 on powerpc64le. If you know of a better source (Hydra-generated?) please let me know.

There is an official bindist for GHC 8.6.5 for `powerpc64le` which I'd encourage you to use: https://downloads.haskell.org/~ghc/8.6.5/ghc-8.6.5-powerpc64le-fedora29-linux.tar.xz

I don't think nixpkgs can cross compile GHC at the moment (it can build a GHC cross compiler), GHC's cross build system is probably going to give you a lot of trouble in that case.
