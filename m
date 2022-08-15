From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] default-crate-overrides.nix: add libevdev for evdev-rs
Date: Mon, 15 Aug 2022 04:22:29 +0000
Message-ID: <186748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit teaches `pkgs/build-support/rust/default-crate-overrides.nix` that `evdev-rs` needs `libevdev`.

With this PR applied I was able to use `crate2nix` to build a project that had a dependency on `evdev-rs`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186748
base-commit: 38dd05d2ec8f35bb1961d54444850d1de7a6b772
