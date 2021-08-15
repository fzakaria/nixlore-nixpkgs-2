From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.tahoe: update for package [WIP]
Date: Sun, 15 Aug 2021 04:51:53 +0000
Message-ID: <134107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134107
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fails to build on my laptop, showing `error: stack overflow (possible infinite recursion)`. I'll be busy for a while, so I'm making this PR (as a draft) in case someone else can figure out how to make it work.

###### Motivation for this change

See https://github.com/tahoe-lafs/community/issues/10. The current NixOS module is for an old version of tahoe, which has been broken in nixpkgs for a long time. Two weeks ago (https://github.com/NixOS/nixpkgs/pull/132197) a PR was merged for a new, working version of Tahoe-LAFS, so the NixOS module needs to be updated accordingly.

Since the previous module didn't work (since Nixpkgs's package was broken), are the breaking changes in this PR an issue?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134107
base-commit: 000973d1a1fbfed6828a56d9893fb4eeed135e33
