From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 07:51:21 +0000
Message-ID: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I've been pointed out in https://github.com/tigase/siskin-im/issues/177 that this module exists: [modules.prosody.im/mod_cloud_notify_encrypted](https://modules.prosody.im/mod_cloud_notify_encrypted)
regardless of my success with the actual issue linked I think the module would be useful in general.

I'm not sure what to do with new modules, should I add it with default enable=false for a while first?
Alternatively I'd be open to just do this in my configuration, but I wouldn't know how to add `luaossl` to the luaEnv cleanly from there.

This is take 2 of https://github.com/NixOS/nixpkgs/pull/162491 -- can't re-open that PR after rebasing the branch...

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213320
base-commit: a95c742e589f84ac437d2305e7af4f1554dd8a7d
