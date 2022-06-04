From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unvanquished: fix sdl event overflow
Date: Sat, 04 Jun 2022 23:08:15 +0000
Message-ID: <176309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176309
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This backports https://github.com/DaemonEngine/Daemon/pull/624

See https://github.com/DaemonEngine/Daemon/issues/600 for the
corresponding issue

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (the only supported platform)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176309
base-commit: daeda0283b4cc463054886669d0f32aec0b1f83a
