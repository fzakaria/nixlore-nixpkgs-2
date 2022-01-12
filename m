From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Remove applications that depend on python2Packages (Part 2)
Date: Wed, 12 Jan 2022 17:12:35 +0000
Message-ID: <154697.c1011270651@nixpkgs.nixlore.dev>
In-Reply-To: <154697@nixpkgs.nixlore.dev>
References: <154697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154697#issuecomment-1011270651
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.hardkernel_4_14.systemtap
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_4.perf
- linuxKernel.packages.linux_4_9.perf
- linuxPackages_4_14_hardened.perf
- linuxPackages_4_19_hardened.perf
- linuxPackages_hardkernel_latest.perf
- linuxPackages_hardkernel_latest.systemtap
- tlspool

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  5 packages failed to build:

- opae
- python310Packages.cartopy
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx

  48 packages built:

- cargo-flamegraph
- digikam
- enblend-enfuse
- gdal_2
- git-crecord
- hugin
- linuxKernel.packages.linux_4_14.systemtap
- linuxPackages_4_14_hardened.systemtap (linuxKernel.packages.linux_4_14_hardened.systemtap)
- linuxKernel.packages.linux_4_19.systemtap
- linuxPackages_4_19_hardened.systemtap (linuxKernel.packages.linux_4_19_hardened.systemtap)
- linuxKernel.packages.linux_4_4.systemtap
- linuxKernel.packages.linux_4_9.systemtap
- linuxPackages.perf (linuxKernel.packages.linux_5_10.perf)
- linuxPackages.systemtap (linuxKernel.packages.linux_5_10.systemtap)
- linuxPackages_hardened.perf (linuxPackages_5_10_hardened.perf)
- linuxPackages_hardened.systemtap (linuxPackages_5_10_hardened.systemtap)
- linuxKernel.packages.linux_5_15.perf
- linuxKernel.packages.linux_5_15.systemtap
- linuxPackages_5_15_hardened.perf (linuxKernel.packages.linux_5_15_hardened.perf)
- linuxPackages_5_15_hardened.systemtap (linuxKernel.packages.linux_5_15_hardened.systemtap)
- linuxPackages_latest.perf (linuxKernel.packages.linux_5_16.perf)
- linuxPackages_latest.systemtap (linuxKernel.packages.linux_5_16.systemtap)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.systemtap
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_5_4_hardened.systemtap (linuxKernel.packages.linux_5_4_hardened.systemtap)
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages_latest-libre.systemtap (linuxKernel.packages.linux_latest_libre.systemtap)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages-libre.systemtap (linuxKernel.packages.linux_libre.systemtap)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_lqx.systemtap (linuxKernel.packages.linux_lqx.systemtap)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_testing_bcachefs.systemtap (linuxKernel.packages.linux_testing_bcachefs.systemtap)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.systemtap (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- linuxPackages_zen.systemtap (linuxKernel.packages.linux_zen.systemtap)
- python310Packages.rasterio
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.rasterio
- qtcreator
- quickder
- saga
- vigra
