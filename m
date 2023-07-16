From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 16 Jul 2023 22:25:31 +0000
Message-ID: <243619.c1637204671@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1637204671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs I assume by this you mean split it up by change (e.g. apply X change to each version) and not split it up by version (e.g. fix 9.4.5), right? Sure.

Correct!


> My goal with this isn't to build a fully-functional GHC, but just something to bootstrap GHC on otherwise unsupported platforms.

Ah, thanks, now I get it!  Yes this will be very useful, because the ancient GHC-supplied binaries we've been using to bootstrap on `powerpc64le` have ceased working.  So I'd like to use this there too.  Awesome!
