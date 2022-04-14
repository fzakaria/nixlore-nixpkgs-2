From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Thu, 14 Apr 2022 17:16:12 +0000
Message-ID: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This allows us to summon ofborg like this:

@ofborg build pkgsCross.aarch64-multiplatform.stdenvBootstrapTools.build

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux (in progress)
  - [ ] aarch64-linux (in progress)
  - [ ] mips64el-linux (in progress)
  - [ ] powerpc64le-linux (in progress)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168650
base-commit: 4586388f855782243da0e5f64b1b0144f692ef5b
