From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sat, 24 Sep 2022 00:38:47 +0000
Message-ID: <192273.c1256817690@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1256817690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs may be interesting for you to test ghcHEAD on powerpc64le-linux (native compiler). There's no rush though, I expect regressions and plan to fix them bit by bit, since there is no real requirement for ghcHEAD to be free of regressions.

`ghc-9.3.20220406` builds on `powerpc64le-linux` with no problems.

I'm rebuilding the rest of my workstation environment with `haskellPackages = haskell.packages.ghcHEAD` (is there a better way of telling nixpkgs "use `ghcHEAD` unless told otherwise"?)

If there is some reasonably-sized set of "smoke test" packages that are expected to build everywhere that GHC does please let me know and I'll add it to my workstation set.

I managed to get NixOS to boot (https://github.com/NixOS/nixpkgs/pull/192672) on powerpc64le-linux, so perhaps I will be able to run a copy of Hydra on powerpc64le at some point.
