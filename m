From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.4 -> 2.0.5
Date: Thu, 24 Jun 2021 21:16:21 +0000
Message-ID: <128004.c867957107@nixpkgs.nixlore.dev>
In-Reply-To: <128004@nixpkgs.nixlore.dev>
References: <128004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128004#issuecomment-867957107
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128004` at ec8dbc11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- libvirt_5_9_0
- libvmi
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable

  2 packages failed to build:

- linuxPackages_lqx.zfs <https://gist.github.com/08938a672d5afdf896acebc158cb8bb2> (linuxPackages_lqx.zfsStable)
- linuxPackages_zen.zfs <https://gist.github.com/ba3bd43bd30f7f762aad08953f292a0e> (linuxPackages_zen.zfsStable)

  35 packages skipped due to time constraints:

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

  11 packages built successfully:

- haskellPackages.libzfs
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_5_12.zfs (linuxPackages_5_12.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)
- sanoid
- zfs (zfsStable)
- zfstools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128004` at ec8dbc11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable

  37 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- ...

  21 packages built successfully:

- easysnap
- haskellPackages.libzfs
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable)
- linuxPackages_5_12.zfs (linuxPackages_5_12.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable)
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)
- nixopsUnstable
- partition-manager
- sanoid
- virt-top
- zfs (zfsStable)
- zfstools
