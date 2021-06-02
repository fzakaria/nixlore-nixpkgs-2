From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] haskellPackages.greenclip: unbreak
Date: Wed, 02 Jun 2021 23:39:57 +0000
Message-ID: <125433.c853451116@nixpkgs.nixlore.dev>
In-Reply-To: <125433@nixpkgs.nixlore.dev>
References: <125433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125433#issuecomment-853451116
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125433` at ca783d93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- haskellPackages.cabal2nix-unstable
- haskellPackages.greenclip

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:646:3:
```
    |
646 |   meta = { inherit homepage license platforms; }
    |   ^
```
--------

Result of `nixpkgs-review pr 125433` at ca783d93 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- haskellPackages.cabal2nix-unstable
- haskellPackages.greenclip
