From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.1.1 -> 0.4.0
Date: Wed, 28 Jul 2021 23:17:19 +0000
Message-ID: <131863.c888681488@nixpkgs.nixlore.dev>
In-Reply-To: <131863@nixpkgs.nixlore.dev>
References: <131863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131863#issuecomment-888681488
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131863` at c8cf9edc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace

  21 packages failed to build:

- linuxPackages.bcc <https://gist.github.com/a60e509e1792c6ac0ae2958658eea3b4> (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook <https://gist.github.com/85ef3855bdfa12f760c0913103b788ff> (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_19.bcc <https://gist.github.com/d6cfafa1d6de7a657334502d8324a443>
- linuxPackages_5_12.bcc <https://gist.github.com/e8e1e5a2b6eeec9308076fb2e83100b7>
- linuxPackages_5_12.oci-seccomp-bpf-hook <https://gist.github.com/82a563fdb4e0e1c332e2067f5ca6ec43>
- linuxPackages_5_13.bcc <https://gist.github.com/67ff3afab4f460e1369cd39908978c10> (linuxPackages_latest.bcc)
- linuxPackages_5_13.oci-seccomp-bpf-hook <https://gist.github.com/2014e1d9c61acc72b4cd478ef22f3c48> (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bcc <https://gist.github.com/b760707912747621f833754419fd812b>
- linuxPackages_5_4.oci-seccomp-bpf-hook <https://gist.github.com/30f4bbf5afbff2b6f6ab8810714d2a1e>
- linuxPackages_hardened.bcc <https://gist.github.com/0b5e29fbc4bb3db7513a1f9eef9d0ad4>
- linuxPackages_hardened.oci-seccomp-bpf-hook <https://gist.github.com/2ede43050efdaa36a0e7b9f25be804a3>
- linuxPackages_latest_hardened.bcc <https://gist.github.com/60c5c882051505a9dd304eee8a2acf38>
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook <https://gist.github.com/aa07b86e1f8a4be7bb3e524aef61033a>
- linuxPackages_lqx.bcc <https://gist.github.com/b33d0840d874ea933b621528c10d9308>
- linuxPackages_lqx.oci-seccomp-bpf-hook <https://gist.github.com/6359d996dcd864f99ae6e196fb4e169b>
- linuxPackages_testing_bcachefs.bcc <https://gist.github.com/c65b3b7829411c75fd2c45907b80505d>
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook <https://gist.github.com/9d465f1c6095542551251e52c8f96299>
- linuxPackages_xanmod.bcc <https://gist.github.com/278d91826102eddbc5f9f54b0d50deaa>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/4c70e908fa351497e0b0f819e609d00f>
- linuxPackages_zen.bcc <https://gist.github.com/0fcc3413eae19debced63b55e3713d73>
- linuxPackages_zen.oci-seccomp-bpf-hook <https://gist.github.com/46e0eb8bedb978d1ab3fbba39c591aeb>

  27 packages skipped due to time constraints:

- dpdk
- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- pktgen (linuxPackages.pktgen)
- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages_4_14.bcc
- linuxPackages_4_14.bpftrace
- linuxPackages_4_19.bpftrace
- linuxPackages_4_4.bcc
- ...

  4 packages built successfully:

- knot-dns
- knot-resolver
- libbpf
- odp-dpdk (linuxPackages.odp-dpdk)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libbpf/default.nix:38:5:
```
   |
38 |     license = with licenses; [ lgpl21 /* or */ bsd2 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131863` at c8cf9edc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook

  18 packages failed to build:

- linuxPackages.bcc <https://gist.github.com/6bd8e72569440830d39d2612969280fc> (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook <https://gist.github.com/79d6ddfa37dadef9fef304794eabeeb8> (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_14.bcc <https://gist.github.com/1a75ecabeba89663218a8508b0407c6d>
- linuxPackages_4_19.bcc <https://gist.github.com/9ce380b7dac81df210dfd53ca0abb177>
- linuxPackages_5_12.bcc <https://gist.github.com/165a32cc8708749727c98e761be9c0f4>
- linuxPackages_5_12.oci-seccomp-bpf-hook <https://gist.github.com/c9c532d3e1d86a7463760f2718c82f04>
- linuxPackages_5_13.bcc <https://gist.github.com/bc3da8c27902750a42755df649ffbf1c> (linuxPackages_latest.bcc)
- linuxPackages_5_13.oci-seccomp-bpf-hook <https://gist.github.com/98c70f5ad6f56656ae410c68d8c14854> (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bcc <https://gist.github.com/639cab6d178897ffffe48df5a89d3022>
- linuxPackages_5_4.oci-seccomp-bpf-hook <https://gist.github.com/b8e6e59c9f01289c407ffba22c44bd1e>
- linuxPackages_hardened.bcc <https://gist.github.com/80daedc92c08b282d2d20d59a67e200e>
- linuxPackages_hardened.oci-seccomp-bpf-hook <https://gist.github.com/4fa050e817193011ccc5ff9a6a73f606>
- linuxPackages_latest_hardened.bcc <https://gist.github.com/c7842250b6999e462ed1c557f8ebcc4c>
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook <https://gist.github.com/23c7fbb217c0971387b0fd696907773b>
- linuxPackages_lqx.bcc <https://gist.github.com/4500df9cd6b337dbb233198dcb648676>
- linuxPackages_lqx.oci-seccomp-bpf-hook <https://gist.github.com/ce703dfbcf030324e7bb0e02730a644c>
- linuxPackages_zen.bcc <https://gist.github.com/d9ff48ae233b0760d4f74a1edea79357>
- linuxPackages_zen.oci-seccomp-bpf-hook <https://gist.github.com/f3cdbdfbad5b84240a93ddfcc9971026>

  9 packages skipped due to time constraints:

- dpdk
- linuxPackages-libre.bcc
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_4_4.bcc
- linuxPackages_4_9.bcc
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.oci-seccomp-bpf-hook

  5 packages built successfully:

- knot-dns
- knot-resolver
- libbpf
- odp-dpdk (linuxPackages.odp-dpdk)
- suricata

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
