From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rr-unstable: 2020-10-04 -> 2021-07-06
Date: Tue, 06 Jul 2021 23:08:40 +0000
Message-ID: <129481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129481
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the original reason for the rr-unstable package has gone stale, and there has been a proper release (5.4.0) since it was made. However, it has now been over 8 months since a release again, so I figured I would repurpose rr-unstable.

I personally need [this unreleased commit] to be able to use rr at all on an AMD Ryzen 5900X CPU.

[this unreleased commit]: https://github.com/rr-debugger/rr/pull/2762/commits/854b51effa25c7be3d6687ac0d6ef8afe9b3e3bb

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129481
base-commit: e1bc891aec5e3c5ba26349f9664829b0cbbd18e8
