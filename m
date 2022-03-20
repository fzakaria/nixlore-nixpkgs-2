From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] distrobox: 1.2.13 -> 1.2.14
Date: Sun, 20 Mar 2022 19:25:33 +0000
Message-ID: <165012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165012
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Here is the changelog of changes:

+ README: Installation update by [@misobarisic](https://github.com/misobarisic) in [#179]=(https://github.com/89luca89/distrobox/pull/179)
+ README: New Logo by [@j4ckr3d](https://github.com/j4ckr3d) in [#198](https://github.com/89luca89/distrobox/pull/198)
+ docs: add more usage examples and tips
+ docs: document ssh x forwarding, fix [#172](https://github.com/89luca89/distrobox/issues/172)
+ docs: better specify security implications of distrobox
+ docs: update compatibility list
+ all: detect if running sudo and improve error messages for container managers, pointing to documentation [#177](https://github.com/89luca89/distrobox/issues/177)
+ all: better variables escaping, Fix [#183](https://github.com/89luca89/distrobox/issues/183)
+ fix: move selinux fix into create phase
+ install: Remove permissions check and dest_path creation by [@nathanchance](https://github.com/nathanchance) in [#180](https://github.com/89luca89/distrobox/pull/180)
+ install: Prefix install/uninstall option by [@misobarisic](https://github.com/misobarisic) in [#190](https://github.com/89luca89/distrobox/pull/190)
+ install: inform user about PATH at end of installation [#177](https://github.com/89luca89/distrobox/issues/177)
+ enter: escape --workdir argument [#181](https://github.com/89luca89/distrobox/issues/181) by [@nm004](https://github.com/nm004) in [#182](https://github.com/89luca89/distrobox/pull/182)
+ enter: Enter at workdir through child path of '/run/host' by [@ennec-e](https://github.com/ennec-e) in [#186](https://github.com/89luca89/distrobox/pull/186)
+ stop: Add distrobox-stop command by [@misobarisic](https://github.com/misobarisic) in [#196](https://github.com/89luca89/distrobox/pull/196)
+ enter: use container's $PATH when entering by [@gbritton](https://github.com/gbritton) in [#209](https://github.com/89luca89/distrobox/pull/209)
+ create: resolve path before mounting [#204](https://github.com/89luca89/distrobox/issues/204)
+init: If user already exists in /etc/passwd set props again, do not skip by [@ennec-e](https://github.com/ennec-e) in [#176](https://github.com/89luca89/distrobox/pull/176)
+ init: Fix grep match of very short user or group names. by [@lynxnot](https://github.com/lynxnot) in [#197](https://github.com/89luca89/distrobox/pull/197)
+ init: tighter systemd integration with host
+ init: support LDAP/AD mail usernames ([#205](https://github.com/89luca89/distrobox/pull/205))
+ export: support exporting of system flatpaks and document it, Fix [#171](https://github.com/89luca89/distrobox/issues/171)
+ CI: introduce a pipeline to check compatibility problems from the table of supported guests on both docker and podman

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165012
base-commit: 2a804d82aa70ddf078d9a1e4c6250a9a62437e2d
