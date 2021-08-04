From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport 21.05] linuxPackages.evdi: unstable-2021-06-11 -> unstable-2021-07-7
Date: Wed, 04 Aug 2021 14:26:09 +0000
Message-ID: <132668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132668
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 335632575cef3182d8beee6d96bf76d4cd059898)

###### Motivation for this change

###### Things done

Result of `nixpkgs-review pr 132668` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.evdi
- linuxPackages_4_14.evdi
- linuxPackages_4_4.evdi
- linuxPackages_4_9.evdi
- linuxPackages_latest-libre.evdi

  12 packages built:

- displaylink
- linuxPackages.evdi
- linuxPackages_4_19.evdi
- linuxPackages_5_12.evdi
- linuxPackages_5_13.evdi
- linuxPackages_5_4.evdi
- linuxPackages_hardened.evdi
- linuxPackages_latest_hardened.evdi
- linuxPackages_lqx.evdi
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_xanmod.evdi
- linuxPackages_zen.evdi

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132668
base-commit: 935e4fafbb62878b1a933adbc29918fcd340fa15
