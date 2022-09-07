From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unpaper fails cross compile, missing xsltproc
Date: Wed, 07 Sep 2022 19:12:05 +0000
Message-ID: <190171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190171
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#pkgsCross.aarch64-multiplatform.unpaper`

### Build log
```
       > checking minix/config.h presence... no
       > checking for minix/config.h... no
       > checking whether it is safe to define __EXTENSIONS__... yes
       > checking for stdbool.h that conforms to C99... yes
       > checking for _Bool... yes
       > checking for library containing sqrt... -lm
       > checking pkg-config is at least version 0.9.0... yes
       > checking for LIBAV... yes
       > checking for xsltproc... no
       > configure: error: unable to find xsltproc, you need this to build man pages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190171
