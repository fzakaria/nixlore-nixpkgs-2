From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Wed, 08 Mar 2023 13:38:17 +0000
Message-ID: <220153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220153
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
[glualint](https://github.com/FPtje/GLuaFixer) is a linter and pretty printer for Garry's Mod's variant of Lua.
The derivation pretty much just uses the project's own [default.nix](https://github.com/FPtje/GLuaFixer/blob/1.24.1/default.nix).

The package is not available on hackage and the version stated in its cabal file is a constant 0.1.0.0 (even though the github release is at version 1.24.1).
I wasn't sure which version I should for mkDerivation so I didn't modify the 0.1.0.0 which means that the version attribute is effectively meaningless.

Note: Currently based on nixos-22.11 because uuagc-cabal is broken on master.
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220153
base-commit: 7edcdf7b169c33cd3eef9aba50521ce93ee666b8
