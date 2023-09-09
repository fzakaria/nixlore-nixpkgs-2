From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bash: Drop workarounds for eterm
Date: Sat, 09 Sep 2023 09:43:36 +0000
Message-ID: <254208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254208
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Remove it from `nixosTests.terminal-emulators`, so that test set can possibly pass.
  `eterm` was dropped in #254483 as it [does not `build](https://gist.githubusercontent.com/nbraud/a9ca5f0c6a1b4727b64e65f0a96c1d3f/raw/1a2dc67a0e77fc8d3a83e082e6eb8dd63418a7b4/eterm.log)` since May 2022.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254208
base-commit: 51889b299b4a28e027c73e537040ad78863ca3e5
