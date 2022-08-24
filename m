From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: use binutils-2.38 for linux before 5.19
Date: Wed, 24 Aug 2022 09:53:13 +0000
Message-ID: <188121.c1225493921@nixpkgs.nixlore.dev>
In-Reply-To: <188121@nixpkgs.nixlore.dev>
References: <188121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188121#issuecomment-1225493921
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188121` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_9.perf
- linuxPackages_4_14_hardened.perf
- linuxPackages_4_19_hardened.perf
- linuxPackages_hardkernel_latest.perf

  16 packages built:

- cargo-flamegraph
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10.perf)
- linuxPackages.perf (linuxKernel.packages.linux_5_15.perf ,linuxPackages_5_15_hardened.perf ,linuxPackages_hardened.perf)
- linuxPackages_5_18_hardened.perf (linuxKernel.packages.linux_5_18.perf)
- linuxPackages_latest.perf (linuxKernel.packages.linux_5_19.perf)
- linuxKernel.packages.linux_5_4.perf
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_latest.perf)
- linuxPackages_xanmod_tt.perf (linuxKernel.packages.linux_xanmod_tt.perf)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- qtcreator
