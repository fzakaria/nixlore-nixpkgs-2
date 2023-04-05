From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zathura: disable tests if cross
Date: Wed, 05 Apr 2023 23:13:52 +0000
Message-ID: <224903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only part of zathura that won't cross compile is the    documentation and tests.  Also, the dependency for synctex support    (texlive) doesn't cross compile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224903
base-commit: ca50dac040483147bafaabc496db9bdab2d1d440
