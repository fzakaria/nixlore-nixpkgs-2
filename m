From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: bulk update
Date: Sat, 24 Sep 2022 00:18:14 +0000
Message-ID: <192677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of fix-maintainers.pl:
```
Alkeryn is now known on github as alkeryn. Editing maintainer-list.nix…
jayesh-bhoot is now known on github as jayeshbhoot. Editing maintainer-list.nix…
jonaenz is now known on github as JonaEnz. Editing maintainer-list.nix…
yisuidenghua is now known on github as YisuiDenghua. Editing maintainer-list.nix…
marsupialgutz is now known on github as pupbrained. Editing maintainer-list.nix…
ratsclub is now known on github as vtrf. Editing maintainer-list.nix…
NieDzejkob is now known on github as meithecatte. Editing maintainer-list.nix…
joshvanl is now known on github as JoshVanL. Editing maintainer-list.nix…
DesertDevErsin is now known on github as ersinakinci. Editing maintainer-list.nix…
arnottcr is now known on github as urandom2. Editing maintainer-list.nix…
sowelisuwi is now known on github as yanalunaterra. Editing maintainer-list.nix…
arcticlimer is now known on github as viniciusmuller. Editing maintainer-list.nix…
WRMilling is now known on github as wrmilling. Editing maintainer-list.nix…
thetallestjj is now known on github as TheTallestJJ. Editing maintainer-list.nix…
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192677
base-commit: fdecf8e9eee8cc5bca94f8deff7df73e1776e87e
