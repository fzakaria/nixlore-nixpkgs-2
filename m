From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qpdf: fix cross-compilation
Date: Mon, 29 Aug 2022 21:52:07 +0000
Message-ID: <188868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188868
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NixOS#188867

###### Description of changes

If under cross compilation then supply `--with-random=/dev/urandom`. This is the same approach as done for curl.

###### Things done

- Checked native compilation  on x86-64 - no change
- Checked cross compilation `.#pkgsCross.aarch64-multiplatform.qpdf`  - works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188868
base-commit: 05c6bc610cad403406989a1a08c782253e3ac7a1
