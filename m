From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error_with_installing_ventoy-bin_=EF=BC=81?=
Date: Mon, 11 Oct 2021 14:36:58 +0000
Message-ID: <141158.c940089848@nixpkgs.nixlore.dev>
In-Reply-To: <141158@nixpkgs.nixlore.dev>
References: <141158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141158#issuecomment-940089848
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build '<nixos>' -A ventoy-bin`

nix-build '<nixos>' -A ventoy-bin
this derivation will be built:
  /nix/store/ifjkfd8kmp19g6gfvy6s0favkpai3njg-ventoy-bin-1.0.51.drv
building '/nix/store/ifjkfd8kmp19g6gfvy6s0favkpai3njg-ventoy-bin-1.0.51.drv'...
unpacking sources
unpacking source archive /nix/store/azz6kjdqmmx1q5h1irbpy7y2l06z3qz5-ventoy-1.0.51-linux.tar.gz
source root is ventoy-1.0.51
setting SOURCE_DATE_EPOCH to timestamp 1628936032 of file ventoy-1.0.51/ventoy/version
patching sources
applying patch /nix/store/cmyd96dwg5mx9nb4p67rv5kgqps21548-sanitize.patch
patching file Ventoy2Disk.sh
patching file VentoyWeb.sh
patching file tool/VentoyWorker.sh
patching file tool/ventoy_lib.sh
applying patch /nix/store/mmzbgvmqf45ynb6s7rvag24nvf0cpypi-fix-for-read-only-file-system.patch
patching file CreatePersistentImg.sh
patching file tool/VentoyWorker.sh
patch unexpectedly ends in middle of line
patch: **** malformed patch at line 117:

error: builder for '/nix/store/ifjkfd8kmp19g6gfvy6s0favkpai3njg-ventoy-bin-1.0.51.drv' failed with exit code 2
