From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Tue, 08 Jun 2021 09:58:37 +0000
Message-ID: <125977.c856634588@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#issuecomment-856634588
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doctest failures seem to be related to [this GHC issue](https://gitlab.haskell.org/ghc/ghc/-/issues/19763). We may not be able to update GHC until 8.10.6. A somewhat accurate impression of the state of `haskellPackages` can be found [here](https://hydra.nixos.org/eval/1676443) — build failures aren't too many it seems so far, but I'm concerned about the degraded quality. Also some of the packages that transitively fail are important to us (like termonad, …).
