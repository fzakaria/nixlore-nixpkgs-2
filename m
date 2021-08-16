From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scons: use python2 for all scons versions <4
Date: Mon, 16 Aug 2021 13:20:04 +0000
Message-ID: <134322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134322
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


While refactoring this file in a previous PR I accidentally ported
scons 3.0.1 to Python3 which doesn't work. Only Scons >=4 supports
Python3.

cc @putchar: this should fix the conky build (and others)

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134322
base-commit: 5829e325d134d8cec97e50ced527930c57efad1e
