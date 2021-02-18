From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Thu, 18 Feb 2021 23:17:31 +0000
Message-ID: <111864.c781698465@nixpkgs.nixlore.dev>
In-Reply-To: <111864@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#issuecomment-781698465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- clojure-lsp

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

clojure-lsp:

Unused argument: `fetchurl`.
Near pkgs/development/tools/misc/clojure-lsp/default.nix:1:29:
```
  |
1 | { lib, stdenv, callPackage, fetchurl, fetchFromGitHub, leiningen, openjdk11
  |                             ^
```
