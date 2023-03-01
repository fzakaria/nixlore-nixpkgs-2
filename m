From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskell-updates`: update Hackage, in particular `Cabal-3.8.1.0`
Date: Wed, 01 Mar 2023 01:04:49 +0000
Message-ID: <218740.c1449159722@nixpkgs.nixlore.dev>
In-Reply-To: <218740@nixpkgs.nixlore.dev>
References: <218740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218740#issuecomment-1449159722
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann , thanks, can we include

```
       pname = "Cabal";
       version = "3.8.1.0";
       sha256 = "0236fddzhalsr2gjbjsk92rgh8866fks28r04g8fbmzkqbkcnr3l";
       revision = "2";
```
https://github.com/NixOS/nixpkgs/blob/645175db2b2ecb4032005b2c24ff023d44cb6320/pkgs/development/haskell-modules/hackage-packages.nix#L2910-L2913 before `haskell-updates` is merged?

Should I slim down this PR to just this single change? Should I close the PR?
