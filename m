From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.ormolu: fix eval by bumping version
Date: Mon, 20 Feb 2023 00:51:45 +0000
Message-ID: <217238.c1436155642@nixpkgs.nixlore.dev>
In-Reply-To: <217238@nixpkgs.nixlore.dev>
References: <217238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217238#issuecomment-1436155642
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with `haskell.packages.ghc94.override { overrides = final: prev: { ormolu = final.ormolu_0_5_3_0; }; };`! Thanks. I'll tidy up this PR as you said. (My limited knowledge on the Haskell setup in Nix & my use of haskell-flake had me thinking `haskell.packages.ghc94` *was* the compiler, apologies.)
