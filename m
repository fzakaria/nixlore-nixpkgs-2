From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/dhcpd: switch to DynamicUser [v2]
Date: Thu, 20 Jan 2022 15:17:49 +0000
Message-ID: <155895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155895
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Retrying PR #139873

###### Things done

- Tested via:
  - [x] `networking.networkd`
  - [x] `networking.scripted`
  - [x] `ipv6`
  - [x] `systemd-networkd`
  - [x] `systemd-networkd-ipv6-prefix-delegation`
  - [x] `systemd-networkd-dhcpserver`
  - [x] `systemd-networkd-dhcpserver-static-leases`
  - [x] `systemd-networkd-vrf`
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155895
base-commit: e541cd5abeba6db42e5cf5798cf59a381b537442
