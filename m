From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] ghcWithPackages: fix ghclibdir computation with variantSuffix
Date: Thu, 31 Mar 2022 11:14:18 +0000
Message-ID: <166548.c1084436765@nixpkgs.nixlore.dev>
In-Reply-To: <166548@nixpkgs.nixlore.dev>
References: <166548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166548#issuecomment-1084436765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test checklist

- [x] Native
  - [x] `haskellPackages.cabal2nix-unstable`
  - [x] ~~`gitit` service~~ was already broken before
  - [x] ~~`ghc-mod`~~ (n/a)
  - [x] `structured-haskell-mode`
  - [x] `hindent`
  - [x] Normal `ghcWithPackages`
  - [x] integer-simple / native-bignum `ghcWithPackages`
  - [x] musl `ghcWithPackages`
- [x] Cross
  - [x] `pkgsCross.aarch64-multiplatform.haskellPackages.hello`
  - [x] `pkgsCross.aarch64-multiplatform.ghc.withPackages (p: [ p.error ])`
  - [x] `pkgsStatic.haskellPackages.ghc.withPackages (p: [ p.error ])`
