From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: fix invalid gentoo/distfiles urls
Date: Thu, 28 Sep 2023 09:57:20 +0000
Message-ID: <257808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257808
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Gentoo recently updated its [distfile mirror directory structure](https://www.gentoo.org/glep/glep-0075.html#status):

> As of 2019-10-18, the Gentoo Infrastructure team has successfully deployed the filename-hash BLAKE2B 8 layout on Gentoo mirrors. The previous flat directory structure has been removed on 2023-09-14.

This set of patches updates the URLs of a few packages.

This change in Gentoo raises some questions wrt. the discoverability of new releases, etc.; those are *not* addressed in the initial version of this PR (the hash prefixes were determined "manually").

## Things done

- Built on platform(s)
  - [x ] x86_64-linux

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257808
base-commit: a50cea84be6f4706e563b6785418b85977b79a0c
