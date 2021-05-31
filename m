From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: Add upstream patches for Linux kernel 5.12
Date: Mon, 31 May 2021 09:43:19 +0000
Message-ID: <125047.c851366076@nixpkgs.nixlore.dev>
In-Reply-To: <125047@nixpkgs.nixlore.dev>
References: <125047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125047#issuecomment-851366076
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125047` at 5fa1186d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.openafs
- linuxPackages_hardkernel_4_14.openafs_1_8
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_testing_bcachefs.openafs
- linuxPackages_testing_bcachefs.openafs_1_8

  2 packages failed to build:

- linuxPackages_hardened.openafs <https://gist.github.com/f59caba8d7f6bf50798a6e01e7355efa> (linuxPackages_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs <https://gist.github.com/c29559630bcbac4d1cc3ac2ac5f38689> (linuxPackages_latest_hardened.openafs_1_8)

  7 packages skipped due to time constraints:

- linuxPackages-libre.openafs (linuxPackages-libre.openafs_1_8)
- linuxPackages_4_4.openafs (linuxPackages_4_4.openafs_1_8)
- linuxPackages_4_9.openafs (linuxPackages_4_9.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxPackages_latest-libre.openafs_1_8)
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)

  6 packages built successfully:

- linuxPackages.openafs (linuxPackages.openafs_1_8 ,linuxPackages_5_10.openafs ,linuxPackages_5_10.openafs_1_8)
- linuxPackages_4_14.openafs (linuxPackages_4_14.openafs_1_8)
- linuxPackages_4_19.openafs (linuxPackages_4_19.openafs_1_8)
- linuxPackages_5_11.openafs (linuxPackages_5_11.openafs_1_8)
- linuxPackages_5_12.openafs (linuxPackages_5_12.openafs_1_8 ,linuxPackages_latest.openafs ,linuxPackages_latest.openafs_1_8)
- linuxPackages_5_4.openafs (linuxPackages_5_4.openafs_1_8)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125047` at 5fa1186d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.openafs
- linuxPackages_hardkernel_4_14.openafs_1_8
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8

  2 packages failed to build:

- linuxPackages_hardened.openafs <https://gist.github.com/699276b9ee305c27ffba9bdf56ae4ea7> (linuxPackages_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs <https://gist.github.com/98e7a6c7d2b911b36ce310bfd01c3431> (linuxPackages_latest_hardened.openafs_1_8)

  7 packages skipped due to time constraints:

- linuxPackages-libre.openafs (linuxPackages-libre.openafs_1_8)
- linuxPackages_4_14.openafs (linuxPackages_4_14.openafs_1_8)
- linuxPackages_4_9.openafs (linuxPackages_4_9.openafs_1_8)
- linuxPackages_5_11.openafs (linuxPackages_5_11.openafs_1_8)
- linuxPackages_5_4.openafs (linuxPackages_5_4.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxPackages_latest-libre.openafs_1_8)
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)

  7 packages built successfully:

- linuxPackages.openafs (linuxPackages.openafs_1_8 ,linuxPackages_5_10.openafs ,linuxPackages_5_10.openafs_1_8)
- linuxPackages_4_19.openafs (linuxPackages_4_19.openafs_1_8)
- linuxPackages_4_4.openafs (linuxPackages_4_4.openafs_1_8)
- linuxPackages_5_12.openafs (linuxPackages_5_12.openafs_1_8 ,linuxPackages_latest.openafs ,linuxPackages_latest.openafs_1_8)
- linuxPackages_testing_bcachefs.openafs (linuxPackages_testing_bcachefs.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)

  20 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/buff.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/afs.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/afs/OBSD/osi_vfsops.c'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/config/linux-version'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/Makefile.common.in'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/options.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/bsd.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/conf.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afs/IRIX/osi_vfs.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/openafs/1.8/module.nix:13:3:
```
   |
13 |   name = "openafs-${version}-${kernel.modDirVersion}";
   |   ^
```
Near pkgs/servers/openafs/1.8/module.nix:14:10:
```
   |
14 |   inherit version src;
   |          ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/libuafs/afsload/README'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/ostype.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/cf/osconf.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/external/rra-c-util/m4/krb5-config.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './src/cf/linux-kernel-path.m4'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include' doesn't match anything in file './INSTALL'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/1.3.6/ap_config.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/src' doesn't match anything in file './src/afsweb/apache_includes/buff.h'
Near pkgs/servers/openafs/1.8/module.nix:97:0:
```
   |
97 |     description = "Open AFS client kernel module";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/openafs/1.8/module.nix:90:3:
```
   |
90 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/openafs/1.8/module.nix:86:3:
```
   |
86 |   buildPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
