From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cambalache: init at 0.8.0
Date: Wed, 22 Sep 2021 12:22:21 +0000
Message-ID: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
UI designer for GTK 3 & 4 (sort of like Glade):

https://gitlab.gnome.org/jpu/cambalache

- [x] GTK 3 works but GTK 4 currently does not and no errors are logged, needs debugging. https://gitlab.gnome.org/jpu/cambalache/-/issues/28
- [x] MIME declarations (`$out/share/mime/`) are required for filters in „Open project“ dialogue, can we add them to XDG_DATA_DIRS or something – turns out it is a bug https://gitlab.gnome.org/jpu/cambalache/-/merge_requests/7
- [x] Opening projects is broken on main branch https://gitlab.gnome.org/jpu/cambalache/-/issues/29
- [x] GTK 4’s Broadway daemon should be moved out of `dev` output to reduce runtime closure.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138940
base-commit: 5fbddc8d5888d7029dfa70b86d44a5e8d075b760
