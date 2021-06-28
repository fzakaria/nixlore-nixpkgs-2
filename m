From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [Backport release-21.05] tdesktop: 2.7.5 -> 2.8.0 -> 2.8.1 -> 2.8.3 -> 2.8.4 -> 2.8.11
Date: Mon, 28 Jun 2021 07:29:31 +0000
Message-ID: <128484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128484
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR:

- [x] Is a backport of https://github.com/NixOS/nixpkgs/pull/128219
- [x] Does not include the changes from https://github.com/NixOS/nixpkgs/commit/e9e5f5f84dedea81605e493ea6cec41275a9a8fd (As I didn't know if those changes were supposed to be backported, I didn't included it and manually changed `alsa-lib` into `alsaLib` when cherry-picking commits.

For each cherry-picked commits, I had merge conflicts because of the change in the `alsaLib` name (_from `alsaLib` to `alsa-lib`_).

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128484
base-commit: 2b651977aae59c14d5d7a764ea0cad66f282041b
