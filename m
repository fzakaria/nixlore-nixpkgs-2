From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/logstash: Add logstashJvmOptionsFile option
Date: Mon, 01 Nov 2021 14:39:36 +0000
Message-ID: <144123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144123
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstreaming this change I made to make `logstash` memory usage more manageble in our production setup.

Currently we're not using `logstash` any more, as we first switched to `filebeat` (see PR #144122 where I add a NixOS service for it) and to Prometheus + Grafana + Loki.

However, this might still be useful for `logstash` users.

###### Things done

- module-only change
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

CC recent `logstash` service contributors: @roberth @buckley310 @adisbladis @Mic92 @srhb @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144123
base-commit: edee1c7d24ef56fbe9978b9d88389cc1fe2dc6a7
