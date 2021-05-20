From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] element-desktop: set dbus default for firefox
Date: Thu, 20 May 2021 07:32:46 +0000
Message-ID: <123777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123777
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
allows me to open links in element-desktop in firefox-wayland on sway

until a solution based on https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-820512097 is implemented in nixos, this seems to be the only way to fix this that doesn't involve every wayland user adding a fix for the issue

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/0yjnyhqaqhvxxzqazziz9w6kxwmmh05v-element-desktop-1.7.28	 1219371984`
  - `/nix/store/bb8pl84j5gfrhwy7z2bh25msdv3i35hw-element-desktop-1.7.28	 1219372032`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123777
base-commit: c03bb4d8126bd36b0a7bdd4454f3687068ab0492
