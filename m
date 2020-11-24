From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Tue, 24 Nov 2020 19:20:23 +0000
Message-ID: <104683.c733182084@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683#issuecomment-733182084
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on nixpkgs commit which you are using. A week ago `pkgs.haskellPackages` were pointing to `pkgs.haskell.packages.ghc884`, now it's

```
pkgs/top-level/all-packages.nix:  haskellPackages = dontRecurseIntoAttrs haskell.packages.ghc8102;
```
