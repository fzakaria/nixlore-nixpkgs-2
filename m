From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: Add upstream patches for Linux kernel 5.11
Date: Fri, 19 Feb 2021 12:16:12 +0000
Message-ID: <113666.c782039238@nixpkgs.nixlore.dev>
In-Reply-To: <113666@nixpkgs.nixlore.dev>
References: <113666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113666#issuecomment-782039238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113666` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

16 packages marked as broken and skipped:

- linuxPackages-libre.openafs
- linuxPackages-libre.openafs_1_8
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8
- linuxPackages_hardkernel_4_14.openafs
- linuxPackages_hardkernel_4_14.openafs_1_8
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_latest-libre.openafs
- linuxPackages_latest-libre.openafs_1_8
- linuxPackages_latest_hardened.openafs
- linuxPackages_latest_hardened.openafs_1_8
- linuxPackages_latest_xen_dom0_hardened.openafs
- linuxPackages_latest_xen_dom0_hardened.openafs_1_8
- linuxPackages_xen_dom0_hardened.openafs
- linuxPackages_xen_dom0_hardened.openafs_1_8

12 packages built:

- linuxPackages.openafs (linuxPackages.openafs_1_8 ,linuxPackages_5_4.openafs ,linuxPackages_5_4.openafs_1_8)
- linuxPackages_4_14.openafs (linuxPackages_4_14.openafs_1_8)
- linuxPackages_4_19.openafs (linuxPackages_4_19.openafs_1_8)
- linuxPackages_4_4.openafs (linuxPackages_4_4.openafs_1_8)
- linuxPackages_4_9.openafs (linuxPackages_4_9.openafs_1_8)
- linuxPackages_5_10.openafs (linuxPackages_5_10.openafs_1_8)
- linuxPackages_5_11.openafs (linuxPackages_5_11.openafs_1_8 ,linuxPackages_latest.openafs ,linuxPackages_latest.openafs_1_8)
- linuxPackages_latest_xen_dom0.openafs (linuxPackages_latest_xen_dom0.openafs_1_8)
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_testing_bcachefs.openafs (linuxPackages_testing_bcachefs.openafs_1_8)
- linuxPackages_xen_dom0.openafs (linuxPackages_xen_dom0.openafs_1_8)
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

linuxPackages_4_14.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_4_19.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_4_4.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_4_9.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_5_10.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_5_11.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_latest_xen_dom0.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_lqx.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_testing_bcachefs.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_xen_dom0.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

linuxPackages_zen.openafs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './build-tools/config.guess'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './configure.ac'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/JAVA/libjafs/Makefile.in'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/tests/OpenAFS/errtrans.pm'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/splint.cfg'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildall.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-makesrc.sh'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/packaging/RedHat/openafs-buildfedora.pl'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DARWIN.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.DFBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.IRIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.AIX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.NBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.SOLARIS.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.HPUX.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libafs/MakefileProto.OBSD.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/lwp/process.default.s'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/dir.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/pass2.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/utilities.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/vprintf.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/main.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/vfsck/inode.c'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/WINNT/kfw/inc/krb4/conf.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.2/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/ap_config.h'
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.1/buff.h'
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
```
Please check the offending substituteInPlace for typos or changes in source.

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:76:3:
```
   |
76 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:80:3:
```
   |
80 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
