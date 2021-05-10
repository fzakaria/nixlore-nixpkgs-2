From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libreelec-dvb-firmware: init at 1.4.2
Date: Mon, 10 May 2021 15:54:49 +0000
Message-ID: <122463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122463
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The upstream for openelec-dvb-firmware has not received an update since 2017-03-29. LibreELEC/dvb-firmware seems a far more maintained equivalent. This PR removes openelec-dvb-firmware as a derivation and aliases it to libreelec-dvb-firmware. openelec-dvb-firmware does not contain support for the Geniatech T230C in the below provided device as far as I am aware, whereas LibreELEC/dvb-firmware does.

I have tested execution of the firmware for the device `Conexant Systems (Rockwell), Inc. EyeTV Stick` with the ID of `0572:c68a`. I do not have the other devices from either repositories.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122463
base-commit: 00037f740333a18292326e9fd5c0163c91fe41de
