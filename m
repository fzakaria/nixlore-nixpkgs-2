From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] zfs: Linux 5.14 compatibility
Date: Tue, 21 Sep 2021 21:06:10 +0000
Message-ID: <138828.c924383530@nixpkgs.nixlore.dev>
In-Reply-To: <138828@nixpkgs.nixlore.dev>
References: <138828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138828#issuecomment-924383530
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138828` at 6c840afd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- libvirt_5_9_0
- libvmi
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable

  45 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- libceph
- ...

  18 packages built successfully:

- haskellPackages.libzfs
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable)
- linuxPackages_5_14.zfs (linuxPackages_5_14.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_latest_hardened.zfs ,linuxPackages_latest_hardened.zfsStable)
- linuxPackages_hardened.zfsUnstable (linuxPackages_latest_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)
- linuxPackages_lqx.zfsUnstable
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)
- linuxPackages_zen.zfsUnstable
- sanoid
- zfs (zfsStable)
- zfsUnstable
- zfstools
