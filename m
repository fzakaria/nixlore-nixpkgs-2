From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.cabal2nix: build against latest Cabal(-syntax) version to support newer syntax
Date: Wed, 17 May 2023 13:15:44 +0000
Message-ID: <232423.c1551375130@nixpkgs.nixlore.dev>
In-Reply-To: <232423@nixpkgs.nixlore.dev>
References: <232423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232423#issuecomment-1551375130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People regularly run into this, so it may be something sensible to do. An overlay upgrading Cabal for cabal2nix should only affect pkgs.cabal2nix (and maybe haskellPackages.cabal2nix-unstable), but not haskell.packages.*.cabal2nix, so it remains possible to use it as a library.
