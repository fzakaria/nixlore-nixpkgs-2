From: "sbc64" <sbc64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openethereum v3.0.1 -> v3.1.0 + macOS build capabilities
Date: Wed, 11 Nov 2020 18:06:14 +0000
Message-ID: <103475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103475
X-GitHub-Login: sbc64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update openethereum v3.0.1 -> v3.1.0

###### Things done

Updated the version and sha256sums

Allow MacOS to build. See: https://github.com/NixOS/nixpkgs/pull/99212

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [-] macOS Indirectly from https://github.com/NixOS/nixpkgs/pull/99212
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using "`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103475
base-commit: 0d283b5139c06705de7689e70d2c0ed119740a62
