From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.0-rc5 -> 2.1.0-rc6
Date: Sun, 30 May 2021 04:38:31 +0000
Message-ID: <124938.c850938697@nixpkgs.nixlore.dev>
In-Reply-To: <124938@nixpkgs.nixlore.dev>
References: <124938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124938#issuecomment-850938697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124938` at 91788472 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable

  5 packages skipped due to time constraints:

- linuxPackages-libre.zfsUnstable
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfsUnstable
- linuxPackages_latest-libre.zfsUnstable
- linuxPackages_xanmod.zfsUnstable

  11 packages built successfully:

- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_5_11.zfsUnstable
- linuxPackages_5_12.zfsUnstable (linuxPackages_latest.zfsUnstable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfsUnstable
- linuxPackages_latest_hardened.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_zen.zfsUnstable
- zfsUnstable

--------

Result of `nixpkgs-review pr 124938` at 91788472 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfsUnstable

  5 packages skipped due to time constraints:

- linuxPackages-libre.zfsUnstable
- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_5_11.zfsUnstable
- linuxPackages_5_12.zfsUnstable (linuxPackages_latest.zfsUnstable)
- linuxPackages_latest-libre.zfsUnstable

  12 packages built successfully:

- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfsUnstable
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfsUnstable
- linuxPackages_latest_hardened.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable
- linuxPackages_xanmod.zfsUnstable
- linuxPackages_zen.zfsUnstable
- zfsUnstable

  7 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-import.target'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-share.service'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-volumes.target'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-zed.service'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs.target'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-mount.service'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/y8pxyn6xjkf5jzmngh19vrzasfhimgxd-zfs-user-2.1.0-rc6/etc/systemd/system/zfs-volume-wait.service'
Near pkgs/os-specific/linux/zfs/default.nix:175:0:
```
    |
175 |         description = "ZFS Filesystem Linux Kernel module";
    | ^
```
