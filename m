From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] esphome: 1.16.0 -> 1.17.1
Date: Tue, 04 May 2021 15:13:40 +0000
Message-ID: <121705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/esphome/esphome/releases/tag/v1.17.0
https://github.com/esphome/esphome/releases/tag/v1.16.2
https://github.com/esphome/esphome/releases/tag/v1.16.1

Update licensing, enable test suite.

<s>Not tested against an actual device yet.</s>
```
[17:56:18][I][app:105]: ESPHome version 1.17.0 compiled on May  4 2021, 17:54:20
[...]
[17:56:31][D][api.connection:617]: Client 'Home Assistant 2021.4.6 (172.23.42.122)' connected successfully!
[...]
[17:57:05][D][switch:029]: '208393_relay' Toggling ON.
[17:57:06][D][switch:045]: '208393_relay': Sending state ON
[17:57:06][D][light:265]: 'led' Setting:
[17:57:06][D][light:274]:   State: ON
[17:57:06][D][light:304]:   Transition Length: 1.0s
[17:57:07][D][switch:029]: '208393_relay' Toggling OFF.
[17:57:07][D][switch:045]: '208393_relay': Sending state OFF
[17:57:07][D][light:265]: 'led' Setting:
[17:57:07][D][light:274]:   State: OFF
[17:57:07][D][light:304]:   Transition Length: 1.0s
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/121705
base-commit: ff5fdec09358341fd2cc4a2069f0defd6529451a
