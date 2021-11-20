From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] afterstep: fix build on upcoming binutils-2.36
Date: Sat, 20 Nov 2021 10:40:13 +0000
Message-ID: <146741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146741
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on binutils-2.36 as:

    ar clq libAfterBase.a ashash.o ...
    ar: libdeps specified more than once

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146741
base-commit: a03719be2e676041847e1b59dafa8ab668fa2d2a
