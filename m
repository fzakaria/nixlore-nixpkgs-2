From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2_xen: pull upstream fix for binutils-2.36
Date: Sun, 21 Nov 2021 21:07:42 +0000
Message-ID: <146927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146927
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change linkage on binutils-2.36 fails as:

    ld: section .note.gnu.property VMA [0000000000400158,0000000000400187]
      overlaps section .bss VMA [000000000000f000,000000000041e1b7]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146927
base-commit: 8612c1c07ff54eb3ed024df06c29a1b114b894cb
