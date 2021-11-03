From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Wed, 03 Nov 2021 09:32:20 +0000
Message-ID: <142641.c958780347@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-958780347
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In talking to @sternenseemann, we decided it might be alright to ignore the ghc921 problems on aarch64 for now (since there isn't a fix upstream yet??), but if anyone wants to look into it, it would of course be appreciated.

I don't think there's much we can do about it, except maybe bisecting GHC (ugh) between 9.2.1-rc1 and 9.2.1 proper. GHC upstream knows about [the problem](https://gitlab.haskell.org/ghc/ghc/-/issues/20594) and is looking into it, as far as I can tell.
