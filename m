From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lensfun: update lensfun databases
Date: Mon, 11 Jan 2021 00:43:39 +0000
Message-ID: <108991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 - Provide a more recent lensfun database, so things like https://github.com/NixOS/nixpkgs/issues/107304 won't happen.
 - Remove the broken lensfun database updater from the output (as described in https://github.com/NixOS/nixpkgs/issues/99009#issuecomment-752794803)
 - add myself as a maintainer

Built Darktable with this PR and verified Sony A7 III is visible in the list.

Closes https://github.com/NixOS/nixpkgs/issues/99009

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @expipiplus1 @cnnrro @cillianderoiste @flosse @mrVanDalo @danieldk @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108991
base-commit: 044a92623c502872803052382b90d0b727334233
