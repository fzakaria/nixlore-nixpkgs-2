From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nxt-python: init at 3.0.1
Date: Tue, 24 May 2022 00:25:02 +0000
Message-ID: <174212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174212
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest version that works with python3. It seems like it
should be testable on MacOSX and Windows so I added those as
platforms.

###### Description of changes

https://github.com/schodet/nxt-python
Version 3.0.1 https://github.com/schodet/nxt-python/commit/7e33871b2a954322224178f8142e5181f3fbf6c4

NXT-Python is a package for controlling a LEGO NXT robot using the Python programming language. It can communicate using either USB or Bluetooth.

Worth noting:
- NXT-Python for Python 2 is no longer supported.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested:
  - [x] Ran `sudo nixos-rebuild test -I nixpkgs=~/Projects/nixpkgs --fast`
- [ ] ~Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)~
  N/A
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [x] Ran `nxt_test` and made sure it could find libusb correctly
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174212
base-commit: 1daa1ede66c69d146407dc9379f6d40de4e51d0d
