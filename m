From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.cabal2nix: build against latest Cabal(-syntax) version to support newer syntax
Date: Sun, 19 Feb 2023 12:41:16 +0000
Message-ID: <232423.c1551371280@nixpkgs.nixlore.dev>
In-Reply-To: <232423@nixpkgs.nixlore.dev>
References: <232423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232423#issuecomment-1551371280
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How have you obtained `cabal2nix`? What `cabal2nix` supports depends on which version of Cabal it is built against. I think in nixpkgs we just use the default one for the default compiler, so 3.6 for 9.2 at the moment.

You can try `haskell.packages.ghc94.cabal2nix` to see if it fixes your problem.
