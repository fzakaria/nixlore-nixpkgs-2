From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixos/nebula: add basic module
Date: Mon, 01 Feb 2021 02:49:08 +0000
Message-ID: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nebula is similar to tinc, which is already packaged at [nixos/modules/services/networking/tinc.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/tinc.nix). This module allows users to easily add a machine to a Nebula vpn, provided they manage the secret keys on their own.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111518
base-commit: 2c0e6a0e69af6c9a132f93d8500d50606e074f1f
