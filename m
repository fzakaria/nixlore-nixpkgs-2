From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] GNOME updates 2022-04-01
Date: Fri, 01 Apr 2022 03:46:31 +0000
Message-ID: <166754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166754
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### gnome.aisleriot: 3.22.21 → 3.22.22

https://gitlab.gnome.org/GNOME/aisleriot/-/compare/3.22.21...3.22.22

- Look for themes in .local/share/aisleriot/cards. ([#268](https://gitlab.gnome.org/GNOME/aisleriot/-/issues/268))
- Fix build with default guile version we use. ([#925](https://gitlab.gnome.org/GNOME/aisleriot/-/issues/925))

###### gnome.five-or-more: 3.32.2 → 3.32.3

https://gitlab.gnome.org/GNOME/five-or-more/-/compare/3.32.2...3.32.3

- Fix build with latest vala ([#26](https://gitlab.gnome.org/GNOME/five-or-more/issues/26))

###### gnome.gucharmap: 14.0.2 → 14.0.3

https://gitlab.gnome.org/GNOME/gucharmap/-/compare/14.0.2...14.0.3

- Just translations

###### gnome.sushi: 41.0 → 41.1

https://gitlab.gnome.org/GNOME/sushi/-/compare/41.0...41.1

- [text: Allow right-clicks to show context menu for GtkSourceView](https://gitlab.gnome.org/GNOME/sushi/-/commit/c771ecc4bf9f25d9397b74a06af30719d5b79865)
- [html: enable web process sandbox](https://gitlab.gnome.org/GNOME/sushi/-/commit/3fcb670f738591196dc3f461999fadc4c4646c86)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166754
base-commit: eec8114f2d3c2c0712a0471e1f65ba4d891bdae8
