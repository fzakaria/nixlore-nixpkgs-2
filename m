From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sun, 12 Mar 2023 11:32:12 +0000
Message-ID: <220812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
1. promscale was updated from `0.10.0` to `0.17.0`
2. which required adding separate `promscale_extension` for `postgresql` built using  `buildPgxExtension` function developed [here](https://github.com/NixOS/nixpkgs/pull/186276)
3. Added myself to maintainers 

P.S. This PR was prepared before the `promscale` team [announced](https://github.com/timescale/promscale/issues/1836) deprecation of the project, but since it was already made I'm submitting it anyways.

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://github.com/NixOS/nixpkgs/blob/556fcb7fcb35318ce987c4138355035d078cb614/nixos/tests/promscale.nix) for `postgresql` 12, 13, 14 
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220812
base-commit: c6341a30a65e7ddc34cedc07eedfb0d136a3e369
