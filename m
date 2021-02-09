From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 22:16:12 +0000
Message-ID: <112591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version 5.0.0 released:
https://github.com/wwmm/pulseeffects/releases/tag/v5.0.0

As of this version PulseEffects uses PipeWire instead of PulseAudio. Because of the currently lesser adoption of PipeWire, legacy version of PulseEffects (pulseeffects-legacy) was added. Further updates of the legacy version can be acquired from corresponding branch https://github.com/wwmm/pulseeffects/tree/pulseaudio-legacy. Please note, that legacy branch is in maintenance mode and no longer under development.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112591
base-commit: 8d7a505faf9976a80551c20159abc729caea189d
