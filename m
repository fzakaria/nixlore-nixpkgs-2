From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Fri, 18 Jun 2021 14:01:29 +0000
Message-ID: <127355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

programmer-calculator is a terminal calculator for programmers.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Comments

One concern I have is that this package contains a binary named `pcalc`. A _different_ package named `pcalc` already exists in nixpkgs that also contains a binary with this name. I noticed `priority` in metadata which I think would prioritize one of these over the other? But it wasn't clear to me which is higher priority. Another option is to just rename this binary from `pcalc` -> `programmer-calculator` or something similar. I'm not sure what the usual approach to these sorts of problems is. Any guidance is welcome! Thank you! 😄

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127355
base-commit: 0b0e76080aed014fdb9e9b809ed8fda1e797baf5
