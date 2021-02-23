From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.libusb1: 1.9.1 -> 1.9.2
Date: Tue, 23 Feb 2021 08:10:13 +0000
Message-ID: <114082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114082
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version bump

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using nixpkgs-review
- [x] Tested execution of all binary files (none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- glasgow (python38Packages.glasgow)
- python37Packages.glasgow
- python39Packages.glasgow

  35 packages built:

- electron-cash
- electrum
- electrum-ltc
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- libfx2 (python38Packages.fx2)
- nrfutil
- python37Packages.adb-homeassistant
- python37Packages.adb-shell
- python37Packages.androidtv
- python37Packages.firetv
- python37Packages.fx2
- python37Packages.hwi
- python37Packages.keepkey
- python37Packages.keepkey_agent
- python37Packages.libusb1
- python37Packages.trezor
- python37Packages.trezor_agent
- python38Packages.adb-homeassistant
- python38Packages.adb-shell
- python38Packages.androidtv
- python38Packages.firetv
- python38Packages.keepkey
- python38Packages.libusb1
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.adb-homeassistant
- python39Packages.adb-shell
- python39Packages.androidtv
- python39Packages.firetv
- python39Packages.fx2
- python39Packages.keepkey
- python39Packages.libusb1
- python39Packages.trezor
- steamcontroller

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114082
base-commit: 7b9922ecddcefad6f37ca1db7a95463f6c7448db
