From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskellPackages.bytestring-trie: unbreak
Date: Sat, 23 Oct 2021 06:33:16 +0000
Message-ID: <142640.c950101632@nixpkgs.nixlore.dev>
In-Reply-To: <142640@nixpkgs.nixlore.dev>
References: <142640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142640#issuecomment-950101632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142640` at bd0e2e52 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- haskellPackages.bytestring-trie

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:663:3:
```
    |
663 |   meta = { inherit homepage license platforms; }
    |   ^
```
--------

Result of `nixpkgs-review pr 142640` at bd0e2e52 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- haskellPackages.bytestring-trie
- mtxclient
- nheko
- pgmetrics
- recursive

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:663:3:
```
    |
663 |   meta = { inherit homepage license platforms; }
    |   ^
```
