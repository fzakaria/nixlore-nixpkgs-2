From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Sat, 20 May 2023 23:36:13 +0000
Message-ID: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
(corrected and updated version of #222356)

[glualint](https://github.com/FPtje/GLuaFixer) is a linter and pretty printer for Garry's Mod's variant of Lua.
The derivation pretty much just uses the project's own [default.nix](https://github.com/FPtje/GLuaFixer/blob/1.24.1/default.nix).

The package is not available on hackage and the version stated in its cabal file is a constant 0.1.0.0 (even though the github release is at version 1.24.3). The derivation uses the github release version.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233112
base-commit: 8823c6a4e8ed1076f80e699baacb058cdf3167f3
