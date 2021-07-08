From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wlroots: 0.14.0 -> 0.14.1
Date: Thu, 08 Jul 2021 15:58:44 +0000
Message-ID: <129667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129667
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/swaywm/wlroots/releases/tag/0.14.1

nixpkgs-review:
```
23 packages updated:
cage cagebreak dwl fuzzel grimshot hikari labwc nwg-panel qt-video-wlr river-unstable sway sway-unwrapped tinywl (0.14.0 → 0.14.1) waybar waybox-unstable wayfire wayfire wbg-unstable wcm wcm wf-shell wio wlroots (0.14.0 → 0.14.1)

23 packages built:
cage cagebreak dwl fuzzel hikari labwc nwg-panel qt-video-wlr river sway sway-contrib.grimshot sway-unwrapped tinywl waybar waybox wayfire wayfireApplications-unwrapped.wayfire wayfireApplications-unwrapped.wayfirePlugins.wf-shell wayfireApplications-unwrapped.wcm wbg wcm wio wlroots
```
VM tests:
```console
$ nix-build -A nixosTests.sway -A nixosTests.cage -A nixosTests.cagebreak
/nix/store/jzk1iimp9kpzxfjggms6yniiqar8nbwp-vm-test-run-sway
/nix/store/gv1zcwvbv8zrxb8jihksas5v5lwkvjba-vm-test-run-cage
/nix/store/asa56l4yyjqmq93k1cdbbw6a8lhfjv1x-vm-test-run-cagebreak
```
Briefly tested: tinywl, sway, cage, and cagebreak

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129667
base-commit: 2ed84aa0f2103851abfa88595a20b9b38344203b
