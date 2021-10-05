From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: fix compilation on aarch64 with version 0.3.38
Date: Tue, 05 Oct 2021 15:36:38 +0000
Message-ID: <140632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140632
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release did contain a bug that caused aarch64 compilation to fail
and was fixed upstream after the release.  With this PR we just picking
that commit early (without having to wait one release).

###### Motivation for this change

###### Things done

- Built on platform(s)
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140632
base-commit: e9ab5bfe00c5c0dfa95351a32820acba889ea859
