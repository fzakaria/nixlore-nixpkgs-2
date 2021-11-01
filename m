From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add filebeat service
Date: Mon, 01 Nov 2021 14:31:36 +0000
Message-ID: <144122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144122
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstreaming the `filebeat` service I wrote (but currently don't use, as we're currently using Grafana + Loki).

I wrote it for an older version of `filebeat`, so the example is out of date.

The running as `root` is ugly but probably OK, but the `nobody:nogroup` approach might not be the best way to do it any more.

I'd be happy if somebody else who cares about `filebeat` could pick this up, thus makng this a draft PR.

###### Things done

- module-only change
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144122
base-commit: edebe874a4f0a6ea0c6eb8e80e1e0e173f59e692
