From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] androidStudioPackages.{stable,beta,canary}: update
Date: Wed, 05 May 2021 05:50:50 +0000
Message-ID: <121771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121771
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update Android Studio packages to use latest available versions.
Adjust package derivation to take into account changed path to `LLDBFrontend` binary in newest canary version.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121771
base-commit: 5d4a430472cafada97888cc80672fab255231f57
