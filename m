From: "dsp" <dsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Tue, 19 Jul 2022 08:34:46 +0000
Message-ID: <182023.c1188762714@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1188762714
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Sorry, I don't have a derivation. I tried setting up a flake file (current version here: https://gist.github.com/dsp/05dd9e3402bf4454f10e5ff7684c8b0b) to build Glean and HSThrift, but I wasn't able to get either `callCabal2Nix` or `callPackage` working due to the cabal version mismatch. When I use ghc8 packages and use callCabal2Nix it uses cabal 3.2 or 3.4 which fails to build. So I am not even sure how to get started building my own cabal with GHC8 in the build process.
