From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Pantheon: prepare for vala 0.56
Date: Mon, 14 Mar 2022 09:11:10 +0000
Message-ID: <164085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164085
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

So they won't fail to build when vala 0.56 becomes default (which will likely happen in the [GNOME 42 pull request](https://github.com/NixOS/nixpkgs/pull/160343)).

Previous "prepare for xxx" PR: #154837

###### Things done

- On x86_64-linux, use Vala 0.55.91 to build Pantheon packages:
  - [x] Built nixosTests.pantheon
  - [x] Built pantheon.appcenter pantheon.sideload
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164085
base-commit: 1a268c42c8b0550f70da78c136171799481b0d97
