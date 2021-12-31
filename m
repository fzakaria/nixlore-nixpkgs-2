From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: update stackage and hackage
Date: Fri, 31 Dec 2021 01:13:26 +0000
Message-ID: <152408.c1003231393@nixpkgs.nixlore.dev>
In-Reply-To: <152408@nixpkgs.nixlore.dev>
References: <152408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152408#issuecomment-1003231393
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are currently a whole bunch of failures on Darwin:

https://github.com/cdepillabout/nix-haskell-updates-status/tree/ed66299bcbcff2122c7abef32b37b50c37685c85

On Matrix, sterni was suggesting that these errors were introduced somewhere between 44f52594d1a0dda1848f227b34a0b088dcb1e11d and c066e2f31649da0324f3e9a2f60cf9834e2261db.

I'd appreciate help from anyone with interest in OSX in tracking this down and fixing it.

Some people that I've seen on past OSX-related issues that might be interested: @domenkozar, @roberth, @jkachmar, @NixOS/darwin-maintainers 

--------------------------------

Not strictly related, but there are also a few darwin-related Haskell PRs/issues currently open that could use a review or a final push:

- https://github.com/NixOS/nixpkgs/pull/149942
- https://github.com/NixOS/nixpkgs/pull/152037
- https://github.com/NixOS/nixpkgs/pull/152581 (this one is probably fine and just needs to be merged in, although it would of course be welcome if someone could test)
- https://github.com/NixOS/nixpkgs/pull/147964
- https://github.com/NixOS/nixpkgs/issues/140774
