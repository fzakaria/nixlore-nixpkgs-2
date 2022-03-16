From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add static build of z3 library
Date: Wed, 16 Mar 2022 09:33:47 +0000
Message-ID: <164393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164393
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Many libraries (ncurses, zlib and glibc, to name a few) have a statically compiled option, but z3 does not. z3 already has `--staticlib` and `--staticbin` flags for it's setup.py, but we don't use them.

As far as I can tell, there might be some complications regarding a statically linked c++ stdlib to link against, but I'm guessing it's solvable by someone more experienced than me.

Reference: https://github.com/Z3Prover/z3/blob/master/scripts/mk_util.py#L657-L658

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164393
