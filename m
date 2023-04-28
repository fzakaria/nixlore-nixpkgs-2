From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: enable debuginfod support only on platforms with elfutils support
Date: Fri, 28 Apr 2023 10:02:03 +0000
Message-ID: <228697.r1405636972@nixpkgs.nixlore.dev>
In-Reply-To: <228697@nixpkgs.nixlore.dev>
References: <228697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228697#pullrequestreview-1405636972
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works perfectly for me, thanks for the swift response and fix!

Result of `nixpkgs-review pr 228697` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- cargo-valgrind
- gef
- libinsane
- plm
- trealla
- valgrind

  4 packages failed to build:

- nimPackages.bumpy
- nimPackages.eris
- nimPackages.pixie
- nimPackages.vmath

  52 packages built:

- dmd
- gdb
- gdbHostCpuOnly
- gdbgui
- nim (nimPackages.nim)
- nimPackages.asciigraph
- nimPackages.asynctools
- nimPackages.base32
- nimPackages.base45
- nimPackages.c2nim
- nimPackages.cbor
- nimPackages.chroma
- nimPackages.coap
- nimPackages.flatty
- nimPackages.freedesktop_org
- nimPackages.getdns
- nimPackages.hts-nim
- nimPackages.illwill
- nimPackages.illwillwidgets
- nimPackages.jsonschema
- nimPackages.jsony
- nimPackages.nimSHA2
- nimPackages.nim_builder
- nimPackages.nimraylib-now
- nimPackages.nimsimd
- nimPackages.npeg
- nimPackages.parsetoml
- nimPackages.preserves
- nimPackages.rocksdb
- nimPackages.safeset
- nimPackages.sass
- nimPackages.snappy
- nimPackages.spry
- nimPackages.spryvm
- nimPackages.stew
- nimPackages.syndicate
- nimPackages.taps
- nimPackages.tempfile
- nimPackages.tkrzw
- nimPackages.ui
- nimPackages.x11
- nimPackages.zippy
- nimdow
- nimlsp
- nimmm
- nitter
- nrpl
- promexplorer
- pwndbg
- tinygo
- tridactyl-native
- vimPlugins.fruzzy

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
