From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document pkgs.buildEnv
Date: Sun, 09 Jul 2023 17:20:00 +0000
Message-ID: <251039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251039
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs function `buildEnv` is not clearly documented in the Nixpkgs manual (there is no listing for it in the library functions reference). The first reference you are likely to find for it is in the [Custom Environments](https://nixos.org/manual/nixos/stable/#module-programs-oh-my-zsh-environments) section of the NixOS manual, which simply redirects you to "the docs of buildEnv." The "docs of buildEnv" are the [Building Environments](https://nixos.org/manual/nixpkgs/stable/#sec-building-environment) section of the Nixpkgs manual, which is not strictly documentation about `buildEnv`.

Furthermore, `pkgs.buildEnv` is only really documented in the source (see [here](https://github.com/NixOS/nixpkgs/blob/408c0e8c15a1c9cf5c3226931b6f283c9867c484/pkgs/build-support/buildenv/default.nix)). To make matters worse, there is also a builtin called `buildEnv` (see [here](https://github.com/NixOS/nix/blob/8d871e18225d39a4c256b5416cc275137b8769b9/src/libstore/builtins/buildenv.cc#L163)), which is confusing if you're looking for source code for a function called `buildEnv`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251039
