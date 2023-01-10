From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Tue, 10 Jan 2023 21:44:17 +0000
Message-ID: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There has been much wailing and gnashing of teeth over the "libgcc copying hack":

  - https://github.com/NixOS/nixpkgs/pull/36948 (merged but reverted)
  - https://github.com/NixOS/nixpkgs/pull/209055
  - https://github.com/NixOS/nixpkgs/issues/201254
  - https://github.com/NixOS/nixpkgs/pull/187225
  - https://github.com/NixOS/nixpkgs/issues/36947

To facilitate the excision of this foulness, let's provide an option (on by default) for it.  Turning this option off will be a first step towards removing the hack.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210112
base-commit: fa169bb239d7b2d860af851573569182ee5e0127
