From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libewf: 20171104 -> 20201129
Date: Thu, 03 Dec 2020 10:11:55 +0000
Message-ID: <105716.c737827567@nixpkgs.nixlore.dev>
In-Reply-To: <105716@nixpkgs.nixlore.dev>
References: <105716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105716#issuecomment-737827567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105716` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python37Packages.r2pipe
- python38Packages.r2pipe
- python39Packages.r2pipe

  1 package failed to build:

- testdisk-qt

  2 packages built:

- libewf
- testdisk

testdisk-qt
```
6 warnings generated.
  GEN      moc_qphotorec.cpp
10 warnings generated.
  GEN      rcc_qphotorec.cpp
/nix/store/c3a1zip68rr57sivvdlqczj3r7ybj1rl-coreutils-8.32/bin/mkdir -p lang
1 warning generated.
  GEN      lang/qphotorec.ca.qm
/nix/store/c3a1zip68rr57sivvdlqczj3r7ybj1rl-coreutils-8.32/bin/mkdir -p lang
  GEN      lang/qphotorec.es.qm
/nix/store/c3a1zip68rr57sivvdlqczj3r7ybj1rl-coreutils-8.32/bin/mkdir -p lang
  GEN      lang/qphotorec.fr.qm
/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash: line 1: 58566 Segmentation fault: 11  QT_SELECT=qt5 lrelease -silent lang/qphotorec.ca.ts -qm lang/qphotorec.ca.qm
/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash: line 1: 58572 Segmentation fault: 11  QT_SELECT=qt5 lrelease -silent lang/qphotorec.fr.ts -qm lang/qphotorec.fr.qm
/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash: line 1: 58569 Segmentation fault: 11  QT_SELECT=qt5 lrelease -silent lang/qphotorec.es.ts -qm lang/qphotorec.es.qm
make[2]: *** [Makefile:3481: lang/qphotorec.fr.qm] Error 139
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:3481: lang/qphotorec.es.qm] Error 139
make[2]: *** [Makefile:3481: lang/qphotorec.ca.qm] Error 139
2 warnings generated.
make[2]: Leaving directory '/private/tmp/nix-build-testdisk-7.1.drv-0/testdisk-7.1/src'
make[1]: *** [Makefile:437: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-testdisk-7.1.drv-0/testdisk-7.1'
make: *** [Makefile:376: all] Error 2
```
