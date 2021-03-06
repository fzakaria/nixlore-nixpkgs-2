From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 19:08:25 +0000
Message-ID: <115246.c792028155@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-792028155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build output was to big for github comments https://termbin.com/5gzp

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115246` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages marked as broken and skipped:

  487 packages failed to build and already failed to build on hydra master:

5079 packages built:

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ocaml-ng.ocamlPackages.accessor:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/ocaml/dune.nix:38:3:
```
   |
38 |   meta = (args.meta or {}) // { platforms = args.meta.platforms or ocaml.meta.platforms; };
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
