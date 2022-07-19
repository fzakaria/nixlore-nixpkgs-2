From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Tue, 19 Jul 2022 07:41:56 +0000
Message-ID: <182023.c1188710509@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1188710509
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dsp For what it's worth, it is possible to build `Cabal-3.6` with older versions of GHC.  For instance, on `master` I just tried building `Cabal_3_6_3_0` with `ghc-8.10.7`, and it worked.  The build constraints on Hackage also indicate Cabal can be used with a bunch of older GHCs: https://hackage.haskell.org/package/Cabal-3.6.3.0

Although I guess it is a different story getting the Nixpkgs Haskell builder to actually use a different Cabal version.  Do you have an example Nix derivation that you're not able to get to build?
