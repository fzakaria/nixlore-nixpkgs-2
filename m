From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] elpa-packages 2021-03-13
Date: Sat, 13 Mar 2021 16:12:16 +0000
Message-ID: <116224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116224
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #116106.

###### Things done

I just followed the instructions [here in elpa-packages.nix](https://github.com/applePrincess/nixpkgs/blob/fa8f0094573c5e56fdfa3cadc54cf30b02d0d49c/pkgs/applications/editors/emacs-modes/elpa-packages.nix#L7) for updating Elpa packages.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116224
base-commit: 690a5f1d2ad6c4db000ba38e8311caaab892a38a
