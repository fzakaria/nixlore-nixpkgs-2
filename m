From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-21.05] mercurial: use working patch links
Date: Tue, 27 Jul 2021 14:14:38 +0000
Message-ID: <131689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131689
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally fixed in:
https://github.com/NixOS/nixpkgs/pull/127620

Then we found out that phabricator apparently doesn't generate stable URLs, so it was fixed again in:
https://github.com/NixOS/nixpkgs/commit/67444f8a393846b1431cfeb936e83a9f24725e2d

It seems that these are the final stable links that can also be found in master.

###### Motivation for this change

mercurial can't be build without these correct links.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131689
base-commit: 0a532d8b2231d7d02700af4c4385e299508aa3fe
