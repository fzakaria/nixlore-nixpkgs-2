From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prometheus-modemmanager-exporter: init at 0.1.0, add NixOS module
Date: Thu, 16 Jul 2020 18:40:54 +0000
Message-ID: <93291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93291
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New Prometheus exporter for pulling cellular modem statistics from ModemManager.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

PR structure inspired by my previous PR to add my Elgato Key Light exporter: https://github.com/NixOS/nixpkgs/pull/89810

Assuming a similar group of folks will likely review this, I'll tag the same folks from last time:

/cc @zowoq @Ma27 @WilliButz @mmilata

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93291
base-commit: 5adadd1466344a42c83679c703b0690b152f1a46
