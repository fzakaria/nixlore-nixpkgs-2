From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager-qt: Add patch to rename variables
Date: Fri, 02 Oct 2020 12:23:27 +0000
Message-ID: <99383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99383
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE/krdc@56a0222b518d05c1816aba5a142ea616983ee9ef renamed some
variables resulting in a build failure. The added patch renames the
variables in virt-manager-qt accordingly.

###### Motivation for this change
Fix broken build
ZHF: #97479

###### Things done
* Manually tested by accessing a VM  using VNC instead of spice

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99383
base-commit: c04277eb1ef39bda9d36fec489d86a5b833516d4
