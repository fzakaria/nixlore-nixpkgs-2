From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Sun, 02 Apr 2023 13:32:05 +0000
Message-ID: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

the current ankisyncd server is obsolete and does not work with modern anki clients,
the new version of the ankisyncd python server might work but is hard to build

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

TODO:
- [x] should definitely add something in release notes -> done
- [x] do we want to keep the old package? I'm not sure new server would work with older clients, that's something to test but ENOTIME for the forseable short term future -> removed

cc @euank @Atemu (worked on anki recently) @matt-snider (old ankisyncd maintainer)
interestingly the service has no maintainer...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224366
base-commit: f338f46fff7d10dc2d799f067f99ce1f5cef331d
