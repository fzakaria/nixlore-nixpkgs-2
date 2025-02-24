From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Mon, 24 Feb 2025 10:37:45 +0000
Message-ID: <130556.c2678020667@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-2678020667
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is to not specify `alex` and `happy` in the `build-tools` and `build-tool-depends` and just provide them via Nix in the devshell.

Inspired by https://github.com/haskell/cabal/issues/8434#issuecomment-1652017630

> To clarify my use case is "Nix provides ghc, cabal, and all haskell packages" and then cabal is just used as a build tool without network access.
