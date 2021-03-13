From: "kanwren" <kanwren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tmuxPlugins: re-add mkTmuxPlugin
Date: Sat, 13 Mar 2021 01:47:44 +0000
Message-ID: <116126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116126
X-GitHub-Login: kanwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`mkTmuxPlugin` was removed from `tmuxPlugins` in #115718 (cc @timstott) while changing the name from `mkDerivation`. This just reintroduces it under the new name for anyone using it to build tmux plugins outside of nixpkgs.

No changes to derivation inputs/outputs, no rebuilds required.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116126
base-commit: 5a24206e17857c91f896cb343d2d8981e5ba4ea0
