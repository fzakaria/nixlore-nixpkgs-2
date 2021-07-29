From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.1.1 -> 0.4.0
Date: Thu, 29 Jul 2021 11:20:34 +0000
Message-ID: <131863.c889034188@nixpkgs.nixlore.dev>
In-Reply-To: <131863@nixpkgs.nixlore.dev>
References: <131863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131863#issuecomment-889034188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 131863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.bpftrace
- linuxPackages_latest-libre.oci-seccomp-bpf-hook

  44 packages failed to build and are new build failures:

- linuxPackages.bcc: log was empty
- (linuxPackages_5_10.bcc): log was empty
- linuxPackages.bpftrace: log was empty
- (linuxPackages_5_10.bpftrace): log was empty
- linuxPackages.oci-seccomp-bpf-hook: log was empty
- (linuxPackages_5_10.oci-seccomp-bpf-hook): log was empty
- linuxPackages_4_14.bcc: log was empty
- linuxPackages_4_14.bpftrace: log was empty
- linuxPackages_4_19.bcc: log was empty
- linuxPackages_4_19.bpftrace: log was empty
- linuxPackages_4_4.bcc: log was empty
- linuxPackages_4_4.bpftrace: log was empty
- linuxPackages_4_9.bcc: log was empty
- linuxPackages_4_9.bpftrace: log was empty
- linuxPackages_5_12.bcc: log was empty
- linuxPackages_5_12.bpftrace: log was empty
- linuxPackages_5_12.oci-seccomp-bpf-hook: log was empty
- linuxPackages_5_13.bcc: log was empty
- (linuxPackages_latest.bcc): log was empty
- linuxPackages_5_13.bpftrace: log was empty
- (linuxPackages_latest.bpftrace): log was empty
- linuxPackages_5_13.oci-seccomp-bpf-hook: log was empty
- (linuxPackages_latest.oci-seccomp-bpf-hook): log was empty
- linuxPackages_5_4.bcc: log was empty
- linuxPackages_5_4.bpftrace: log was empty
- linuxPackages_5_4.oci-seccomp-bpf-hook: log was empty
- linuxPackages_hardened.bcc: log was empty
- linuxPackages_hardened.bpftrace: log was empty
- linuxPackages_hardened.oci-seccomp-bpf-hook: log was empty
- linuxPackages_latest_hardened.bcc: log was empty
- linuxPackages_latest_hardened.bpftrace: log was empty
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook: log was empty
- linuxPackages_lqx.bcc: log was empty
- linuxPackages_lqx.bpftrace: log was empty
- linuxPackages_lqx.oci-seccomp-bpf-hook: log was empty
- linuxPackages_testing_bcachefs.bcc: log was empty
- linuxPackages_testing_bcachefs.bpftrace: log was empty
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook: log was empty
- linuxPackages_xanmod.bcc: log was empty
- linuxPackages_xanmod.bpftrace: log was empty
- linuxPackages_xanmod.oci-seccomp-bpf-hook: log was empty
- linuxPackages_zen.bcc: log was empty
- linuxPackages_zen.bpftrace: log was empty
- linuxPackages_zen.oci-seccomp-bpf-hook: log was empty

8 packages built:

- dpdk
- knot-dns
- knot-resolver
- libbpf
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- spdk
- suricata

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dpdk:

/nix/store/4f0j2chl5399f3f2j6cdgid6cpxqh1lf-aws-c-event-stream-0.2.7
  /nix/store/4il2445aiq8f2v2kw0fddi9f2f1akfxb-aws-c-common-0.6.8
  /nix/store/6kd6xnkajkmh7d89lp332r0yjzyjmis4-aws-c-cal-0.5.11
  /nix/store/bzvv0wczbzd3hq0vs23qpp9vamgir05g-s2n-tls-1.0.1
  /nix/store/g0ifc64ndblfxvk17nzqp0nih6fd0qqs-aws-sdk-cpp-1.8.121
  /nix/store/ii3sy98bv82dyxvq3zl7ni9plvn1qq0d-nix-2.3.14-dev
  /nix/store/ka406i4zqa7l35sh5b9yf2hnx15bmfhl-boehm-gc-8.0.4-dev
  /nix/store/n2kwyncq0nf24004wqzjspsh9aa19q3c-busybox-static-x86_64-unknown-linux-musl-1.33.1
  /nix/store/n47fy4xk5vxqfhgiifq1alkpwsc41pmb-libsodium-1.0.18
  /nix/store/qfv2k2rwlsaqdab6fhr9h80c0y4jhq1n-aws-checksums-0.1.11
  /nix/store/rwps7cx0xmkfp3kymym3mgrby8m9nrnp-aws-c-io-0.9.1
  /nix/store/v3qadwn8mqik50x65qfbf1h3f67n32kr-nix-2.3.14-man
  /nix/store/v4yrsagbd6sf5cxdfi5514d6n1521b3m-nix-2.3.14
  /nix/store/vdi4bqhxd1jvy8yzvncwikg7kjrl3ff7-editline-1.17.1
  /nix/store/vvb07m15i3pgyjzglmyb8rf4z4zq5yvd-boehm-gc-8.0.4
copying path '/nix/store/n2kwyncq0nf24004wqzjspsh9aa19q3c-busybox-static-x86_64-unknown-linux-musl-1.33.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v3qadwn8mqik50x65qfbf1h3f67n32kr-nix-2.3.14-man' from 'https://cache.nixos.org'...
copying path '/nix/store/4il2445aiq8f2v2kw0fddi9f2f1akfxb-aws-c-common-0.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/vvb07m15i3pgyjzglmyb8rf4z4zq5yvd-boehm-gc-8.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vdi4bqhxd1jvy8yzvncwikg7kjrl3ff7-editline-1.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6kd6xnkajkmh7d89lp332r0yjzyjmis4-aws-c-cal-0.5.11' from 'https://cache.nixos.org'...
copying path '/nix/store/qfv2k2rwlsaqdab6fhr9h80c0y4jhq1n-aws-checksums-0.1.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ka406i4zqa7l35sh5b9yf2hnx15bmfhl-boehm-gc-8.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n47fy4xk5vxqfhgiifq1alkpwsc41pmb-libsodium-1.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/bzvv0wczbzd3hq0vs23qpp9vamgir05g-s2n-tls-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rwps7cx0xmkfp3kymym3mgrby8m9nrnp-aws-c-io-0.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4f0j2chl5399f3f2j6cdgid6cpxqh1lf-aws-c-event-stream-0.2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/g0ifc64ndblfxvk17nzqp0nih6fd0qqs-aws-sdk-cpp-1.8.121' from 'https://cache.nixos.org'...
copying path '/nix/store/v4yrsagbd6sf5cxdfi5514d6n1521b3m-nix-2.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/ii3sy98bv82dyxvq3zl7ni9plvn1qq0d-nix-2.3.14-dev' from 'https://cache.nixos.org'...
warning: unknown setting 'experimental-features'
warning: unknown setting 'extra-trusted-public-keys'
When evaluating attribute ‘dpdk’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:79:5:
```
   |
79 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/dpdk/default.nix:79:5:
```
   |
79 |     license = with licenses; [ lgpl21 gpl2 bsd2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
