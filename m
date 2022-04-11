From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Mon, 11 Apr 2022 01:06:15 +0000
Message-ID: <168113.c1094439351@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094439351
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > GHC supports PowerPC in general (see [this wiki page](https://gitlab.haskell.org/ghc/ghc/-/wikis/platforms))
>
> That's actually what I'm working on next...

By the way @sternenseemann, I'm using the [Gentoo bootstrapping binaries](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-lang/ghc/ghc-8.10.6.ebuild) for ghc-8.6.5 on powerpc64le.  If you know of a better source (Hydra-generated?) please let me know.  ~~It looks like nixpkgs can't cross-compile GHC, otherwise I'd submit a PR to build it in `cross-trunk` and use that.~~ <-- investigating.
