From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 12:00:04 +0000
Message-ID: <135345.c903699454@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903699454
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135345` at c6da7b96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- haskell.compiler.ghc901
- haskell.compiler.ghcHEAD
- haskell.compiler.integer-simple.ghc901
- haskell.compiler.native-bignum.ghcHEAD

  2 packages built successfully:

- haskell.compiler.ghc8105Binary
- haskell.compiler.ghc8105BinaryMinimal

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ghc/8.10.5-binary.nix:150:3:
```
    |
150 |   name = "ghc-${version}-binary";
    |   ^
```
Near pkgs/development/compilers/ghc/8.10.5-binary.nix:148:10:
```
    |
148 |   inherit version;
    |          ^
```
--------

Result of `nixpkgs-review pr 135345` at fb382c85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- haskell.compiler.ghc8105BinaryMinimal

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ghc/8.10.5-binary.nix:150:3:
```
    |
150 |   name = "ghc-${version}-binary";
    |   ^
```
Near pkgs/development/compilers/ghc/8.10.5-binary.nix:148:10:
```
    |
148 |   inherit version;
    |          ^
```
