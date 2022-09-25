From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sun, 25 Sep 2022 22:39:43 +0000
Message-ID: <192273.c1257294409@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1257294409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However a lot of `haskell.packages.ghcHEAD` fails due to version upper bounds; I assume this is a problem on all platforms not just powerpc64le?
```
error: builder for '/nix/store/xnwn52z4md6vg8k98ygb5iz8r2rxcypv-integer-logarithms-1.0.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > Configuring integer-logarithms-1.0.3.1...
       > Warning: Unknown/unsupported 'ghc' version detected (Cabal 3.9.0.0 supports
       > 'ghc' version < 9.4):
       > /nix/store/v6xasyj7spn4hvdrwi5zsjjdsh0ylas5-ghc-9.5.20220921/bin/ghc is
       > version 9.5.20220921
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.9.0.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > ghc-prim <0.10
       >
       For full logs, run 'nix log /nix/store/xnwn52z4md6vg8k98ygb5iz8r2rxcypv-integer-logarithms-1.0.3.1.drv'.
```
