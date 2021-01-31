From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [staging] autoconf: 2.70 -> 2.71
Date: Sun, 31 Jan 2021 11:08:32 +0000
Message-ID: <111431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111431
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates autoconf to 2.71. This version appears to be mostly a stable release handling some of the breakage of 2.70 and/or fixing compat with newer clang version (on e.g. the Apple M1 machines).

I kept the addition and the switch of the version separate so that we can just revert the switch in case this causes trouble without closing the door on packages (or platforms) requiring the newer version in the future.

###### Things done

- [x] I did run a few NixOS VM tests with with this
- [ ] Built the entire NixOS release set with this (still in process, waiting on my hydra)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111431
base-commit: 309163aed75722119c869bcaa24b3f14e4b11cfc
