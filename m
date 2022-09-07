From: "kleytr6s" <kleytr6s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MythTV: 31.0 -> 32.0
Date: Wed, 07 Sep 2022 01:11:58 +0000
Message-ID: <190082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190082
X-GitHub-Login: kleytr6s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MythTV 
current version 31.0 
desired version 32.0

Note to maintainer
@https://github.com/titanous
I tried installing Mythtv 31.0 in the latest version of NixOS and the following error appeared.
collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:205: mythavtest] Error 1
       > make[2]: Leaving directory '/build/source/mythtv/programs/mythavtest'
       > make[1]: *** [Makefile:67: sub-mythavtest-make_first] Error 2
       > make[1]: Leaving directory '/build/source/mythtv/programs'
       > make: *** [Makefile:66: programs] Error 2
       For full logs, run 'nix log /nix/store/i7hayl96078skrs46yksjqxjsh31cmfv-mythtv-31.0.drv'. 

Reading the log displayed   error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190082
