From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nx-libs: fix build on upcoming binutils-2.36
Date: Sun, 21 Nov 2021 16:37:22 +0000
Message-ID: <146895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146895
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on binutils-2.36 as:

    ar: libdeps specified more than once
    failed command: ar clq libdix.a atom.o colormap.o cursor.o

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146895
base-commit: 53edfe1d1c51c38e2adc4d8eb37a7a2657e3fe01
