From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bamf: 0.5.4 -> 0.5.5
Date: Sun, 05 Sep 2021 05:21:03 +0000
Message-ID: <136750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136750
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://git.launchpad.net/~unity-team/bamf/tree/debian/changelog

  * debian/control:
    - update default vcs to git
    - Drop B-D on dbus-x11, rather versioned build-depend on dbus (>= 1.8)
    - Bump Standards-Version: to 4.1.5.
  * debian/gbp.conf: added default settings
  * [bamf-tab: Fix spelling](https://git.launchpad.net/~unity-team/bamf/commit/?id=ce74bf28e145c954e216512e4298dd3064b82895)
  * [bamf-view: avoid overriding the `timeout` variables after setting them](https://git.launchpad.net/~unity-team/bamf/commit/?id=312c9a29db2d4b33b96d4da71393f4a95f5e78a0)
  * [Remove remnants of long-removed mono stuff.](https://git.launchpad.net/~unity-team/bamf/commit/?id=c58537994a99afe9b545e13aa1ed93dcb8bdc9dd)
  * [Run gtester2xunit.py with Python3, port libxml2/libxslt to lxml module..](https://git.launchpad.net/~unity-team/bamf/commit/?id=e397ac429ca3ba50645ee9b05e4dcf7a8d79d99e)
  * debian/control: Update B-D python-libxslt1 -> python3-lxml.
  * [_add-compile-warning-flags](https://git.launchpad.net/~unity-team/bamf/commit/?id=dc18c114c709e1342471c9748f54ad172b88fb89)


Besides things mentioned in changelog, the update also:

- [configure.ac: bump glib requirement to >= 2.38](https://git.launchpad.net/~unity-team/bamf/commit/?id=b3d127965f9b9522b4e3674a40bcb4bd76691b41) (0.5.5+21.10.20210710)
- [Fixes `g_type_class_add_private()` deprecated](https://git.launchpad.net/~unity-team/bamf/commit/?id=3caeba5e15a72adc79db2f1159de1e74dd3d58c8) (0.5.5+21.10.20210710)

###### Things done

- [x] Tested Pantheon 5.1 and Pantheon 6 with `nixos-rebuild build-vm`.
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136750
base-commit: 5c28c234b39514ec86ce951e71463120c1793738
