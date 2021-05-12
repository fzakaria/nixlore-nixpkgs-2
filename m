From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modemmanager: 1.14.10 -> 1.14.12
Date: Wed, 12 May 2021 17:38:13 +0000
Message-ID: <122747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122747
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump
https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/1.14.12/NEWS
```
ModemManager 1.14.12
-------------------------------------------
This is a new bugfix release of ModemManager.

 * MBIM:
   ** Plug memleak in disconnection logic.
   ** Don't fail IPv4v6 connection attempt if only IPv4 succeeds.

 * QMI:
   ** Fix network registration cancellation logic with asserts disabled.
```
1.16.x (1.16.4 specifically) is already available but I haven't had the time/energy to actually look at why its tests are failing right now.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/122747
base-commit: c136adf58650a2e9988ac4a077d9902cd9f54c3b
