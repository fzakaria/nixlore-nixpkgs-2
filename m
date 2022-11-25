From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sapling: set LOCALE_ARCHIVE properly
Date: Fri, 25 Nov 2022 02:04:13 +0000
Message-ID: <202760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202760
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, `sl` simply fails on any non-NixOS machine with an immediate failure, as it can't set the locale properly.

As usual, this can be fixed by setting LOCALE_ARCHIVE for glibc explicitly. With this, `sl` works out of the box on NixOS and non-NixOS machines.

Also add myself as a maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202760
base-commit: 59acc59808dffdf2d7dbc3097b4d41036be26ad5
