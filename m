From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] raspberrypi: update kernel, eeprom, firmware, libraspberrypi
Date: Mon, 05 Apr 2021 03:59:56 +0000
Message-ID: <118548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates.

- kernel
  - I quickly checked for DRM_AST, but saw no changes, so left it disabled
- libraspberrypi
  - added board revision codes for Pi400 and Compute Module in https://github.com/raspberrypi/userland/commit/3fd8527eefd8790b4e8393458efc5f94eb21a615
- raspberrypi-eeprom
  - removed vl805 from firmware directory in https://github.com/raspberrypi/rpi-eeprom/commit/3e03056215823c567a55bd1fa368e8e95a240127

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118548
base-commit: 28fa31578204b5d3f5a7f91a2d33c980a1a15adb
