From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox 6.1.36 not building on NIXOS unstable 22.11pre398861.36cc29d837e (Raccoon)
Date: Wed, 17 Aug 2022 22:49:43 +0000
Message-ID: <187186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187186
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
nix-channel --update
nixos-rebuild switch

### Build log
```
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/the-linux-kernel.h
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/thread-r0drv-linux.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/thread2-r0drv-linux.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/time-r0drv-linux.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/timer-r0drv-linux.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/linux/waitqueue-r0drv-linux.h
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/generic/semspinmutex-r0drv-generic.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/generic/threadctxhooks-r0drv-generic.cpp
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/r0drv/memobj-r0drv.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/VBox/log-vbox.c
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/version-generated.h
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/revision-generated.h
kBuild: Installing /build/VirtualBox-6.1.36/out/linux.amd64/release/bin/src/vboxdrv/product-generated.h
kBuild: Creating  - /build/VirtualBox-6.1.36/out/linux.amd64/release/obj/vboxdrv-src/Makefile
kBuild: Linking biossums
kBuild: Linking bin2c
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.36/src/VBox/Runtime/common/err/errmsg.cpp
kBuild: Linking filesplitter
kBuild: Linking VBoxCmp
kBuild: xsltproc docbook-refentry-to-C-help.xsl  - /build/VirtualBox-6.1.36/out/linux.amd64/release/obj/Runtime/man/isomakercmd-man.xml
kBuild: Linking DisasmBldProg
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.36/src/VBox/Runtime/common/err/errmsgxpcom.cpp
The failing command:
        @g++                  -m64   -o /build/VirtualBox-6.1.36/out/linux.amd64/release/obj/oiddb2c/oiddb2c /build/VirtualBox-6.1.36/out/linux.amd64/release/obj/oiddb2c/common/asn1/oiddb2c.o     -lpthread   -lm   -lrt   -ldl 
kBuild: Linking oiddb2c
/nix/store/6f3ip4931r0cmnk63cvxx8701kjcxdml-gcc-wrapper-11.3.0/bin/ld: line 254: /nix/store/vhf2cr6immz4qdxd83y025fnxim8mmfg-binutils-2.38/bin/ld: cannot execute binary file: Exec format error
collect2: error: ld returned 126 exit status
kmk: *** [/build/VirtualBox-6.1.36/kBuild/footer-pass2-compiling-targets.kmk:739: /build/VirtualBox-6.1.36/out/linux.amd64/release/obj/oiddb2c/oiddb2c] Error 1
kmk: *** Waiting for unfinished jobs....
kBuild: Linking VBoxDef2LazyLoad
kBuild: Linking ipxezbin
kBuild: Linking uniread
kBuild: Linking vbetables-gen
kBuild: Linking xpidl
kmk: *** Exiting with status 2
error: builder for '/nix/store/vidzh9ghm6f369r016b92r6164fmr5a8-virtualbox-6.1.36.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/py96wmz84l2wfccssyph91wip8bjwi6f-nixos-system-bx26-22.11pre400958.762b0033295.drv' failed to build

### Notify maintainers
<!--
Please @ people who are in the `meta.maintainers` list of the offending package or module.
If in doubt, check `git blame` for whoever last touched something.
-->

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398861.36cc29d837e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187186
