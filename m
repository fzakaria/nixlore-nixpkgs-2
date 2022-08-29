From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] haskellPackages: update hackage and stackage; GHC 9.2.4
Date: Mon, 29 Aug 2022 07:41:18 +0000
Message-ID: <184194.c1229900677@nixpkgs.nixlore.dev>
In-Reply-To: <184194@nixpkgs.nixlore.dev>
References: <184194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184194#issuecomment-1229900677
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance to backport [`haskell.packages.ghc924.hiedb: dontCheck`](https://github.com/NixOS/nixpkgs/pull/184194/commits/3ca851a1d17940d1bb25e73784bfc1ea8d129779) to 22.05? This seems to affect stable too: `nix-shell -p haskell-language-server` fails because `hiedb` tests fail.
