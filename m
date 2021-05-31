From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Mon, 31 May 2021 17:33:30 +0000
Message-ID: <125110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125110
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Driver version bump, needed for compatibility with kernel versions 5.8 and later. Fixes #122999.

This is needed by 21.05 also, if the committer is willing to cherry pick instead of waiting for my follow-up PR.
ZHF: #122042

Tested on MW ProCapture HDMI card.

###### Things done
- [x] Tested using sandboxing](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125110
base-commit: 1138c8bd0f111f2a378b1290851d50934e29d32c
