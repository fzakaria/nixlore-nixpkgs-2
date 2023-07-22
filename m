From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.{mba6x_bl,rtl8812au,rtl8821au,.rtl88x2bu,lttng-modules}: update to latest version
Date: Sat, 22 Jul 2023 00:15:59 +0000
Message-ID: <244620.c1646351396@nixpkgs.nixlore.dev>
In-Reply-To: <244620@nixpkgs.nixlore.dev>
References: <244620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244620#issuecomment-1646351396
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244620` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  66 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.lttng-modules
- linuxKernel.packages.hardkernel_4_14.mba6x_bl
- linuxKernel.packages.hardkernel_4_14.rtl8812au
- linuxKernel.packages.hardkernel_4_14.rtl8821au
- linuxKernel.packages.hardkernel_4_14.rtl88x2bu
- linuxKernel.packages.linux_5_10.lttng-modules
- linuxKernel.packages.linux_5_10_hardened.lttng-modules
- linuxKernel.packages.linux_5_4.lttng-modules
- linuxKernel.packages.linux_5_4_hardened.lttng-modules
- linuxKernel.packages.linux_lqx.lttng-modules
- linuxKernel.packages.linux_lqx.mba6x_bl
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_lqx.rtl8821au
- linuxKernel.packages.linux_lqx.rtl88x2bu
- linuxKernel.packages.linux_xanmod.lttng-modules
- linuxKernel.packages.linux_xanmod.mba6x_bl
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod.rtl8821au
- linuxKernel.packages.linux_xanmod.rtl88x2bu
- linuxKernel.packages.linux_xanmod_latest.lttng-modules
- linuxKernel.packages.linux_xanmod_latest.mba6x_bl
- linuxKernel.packages.linux_xanmod_latest.rtl8812au
- linuxKernel.packages.linux_xanmod_latest.rtl8821au
- linuxKernel.packages.linux_xanmod_latest.rtl88x2bu
- linuxKernel.packages.linux_xanmod_stable.lttng-modules
- linuxKernel.packages.linux_xanmod_stable.mba6x_bl
- linuxKernel.packages.linux_xanmod_stable.rtl8812au
- linuxKernel.packages.linux_xanmod_stable.rtl8821au
- linuxKernel.packages.linux_xanmod_stable.rtl88x2bu
- linuxKernel.packages.linux_zen.lttng-modules
- linuxKernel.packages.linux_zen.mba6x_bl
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl8821au
- linuxKernel.packages.linux_zen.rtl88x2bu
- linuxPackages_5_10_hardened.lttng-modules
- linuxPackages_5_4_hardened.lttng-modules
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_hardkernel_latest.mba6x_bl
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_hardkernel_latest.rtl8821au
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8821au
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtl8821au
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod_latest.lttng-modules
- linuxPackages_xanmod_latest.mba6x_bl
- linuxPackages_xanmod_latest.rtl8812au
- linuxPackages_xanmod_latest.rtl8821au
- linuxPackages_xanmod_latest.rtl88x2bu
- linuxPackages_xanmod_stable.lttng-modules
- linuxPackages_xanmod_stable.mba6x_bl
- linuxPackages_xanmod_stable.rtl8812au
- linuxPackages_xanmod_stable.rtl8821au
- linuxPackages_xanmod_stable.rtl88x2bu
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8821au
- linuxPackages_zen.rtl88x2bu

  25 packages failed to build:

- linuxPackages.mba6x_bl (linuxKernel.packages.linux_6_1.mba6x_bl)
- linuxPackages.rtl8812au (linuxKernel.packages.linux_6_1.rtl8812au)
- linuxPackages.rtl8821au (linuxKernel.packages.linux_6_1.rtl8821au)
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_1.rtl88x2bu)
- linuxPackages_hardened.mba6x_bl (linuxPackages_6_1_hardened.mba6x_bl)
- linuxPackages_hardened.rtl8812au (linuxPackages_6_1_hardened.rtl8812au)
- linuxPackages_hardened.rtl8821au (linuxPackages_6_1_hardened.rtl8821au)
- linuxPackages_hardened.rtl88x2bu (linuxPackages_6_1_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_3.mba6x_bl
- linuxKernel.packages.linux_6_3.rtl8812au
- linuxKernel.packages.linux_6_3.rtl8821au
- linuxKernel.packages.linux_6_3.rtl88x2bu
- linuxPackages_6_3_hardened.mba6x_bl (linuxKernel.packages.linux_6_3_hardened.mba6x_bl)
- linuxPackages_6_3_hardened.rtl8812au (linuxKernel.packages.linux_6_3_hardened.rtl8812au)
- linuxPackages_6_3_hardened.rtl8821au (linuxKernel.packages.linux_6_3_hardened.rtl8821au)
- linuxPackages_6_3_hardened.rtl88x2bu (linuxKernel.packages.linux_6_3_hardened.rtl88x2bu)
- linuxPackages_latest.mba6x_bl (linuxKernel.packages.linux_6_4.mba6x_bl)
- linuxPackages_6_4_hardened.mba6x_bl (linuxKernel.packages.linux_6_4_hardened.mba6x_bl)
- linuxPackages_latest-libre.mba6x_bl (linuxKernel.packages.linux_latest_libre.mba6x_bl)
- linuxPackages-libre.mba6x_bl (linuxKernel.packages.linux_libre.mba6x_bl)
- linuxPackages-libre.rtl8812au (linuxKernel.packages.linux_libre.rtl8812au)
- linuxPackages-libre.rtl8821au (linuxKernel.packages.linux_libre.rtl8821au)
- linuxPackages-libre.rtl88x2bu (linuxKernel.packages.linux_libre.rtl88x2bu)
- linuxPackages_testing_bcachefs.lttng-modules (linuxKernel.packages.linux_testing_bcachefs.lttng-modules)
- linuxPackages_testing_bcachefs.mba6x_bl (linuxKernel.packages.linux_testing_bcachefs.mba6x_bl)

  66 packages built:

- linuxKernel.packages.linux_4_14.lttng-modules
- linuxKernel.packages.linux_4_14.mba6x_bl
- linuxKernel.packages.linux_4_14.rtl8812au
- linuxKernel.packages.linux_4_14.rtl8821au
- linuxKernel.packages.linux_4_14.rtl88x2bu
- linuxPackages_4_14_hardened.lttng-modules (linuxKernel.packages.linux_4_14_hardened.lttng-modules)
- linuxPackages_4_14_hardened.mba6x_bl (linuxKernel.packages.linux_4_14_hardened.mba6x_bl)
- linuxPackages_4_14_hardened.rtl8812au (linuxKernel.packages.linux_4_14_hardened.rtl8812au)
- linuxPackages_4_14_hardened.rtl8821au (linuxKernel.packages.linux_4_14_hardened.rtl8821au)
- linuxPackages_4_14_hardened.rtl88x2bu (linuxKernel.packages.linux_4_14_hardened.rtl88x2bu)
- linuxKernel.packages.linux_4_19.lttng-modules
- linuxKernel.packages.linux_4_19.mba6x_bl
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxKernel.packages.linux_4_19.rtl8821au
- linuxKernel.packages.linux_4_19.rtl88x2bu
- linuxPackages_4_19_hardened.lttng-modules (linuxKernel.packages.linux_4_19_hardened.lttng-modules)
- linuxPackages_4_19_hardened.mba6x_bl (linuxKernel.packages.linux_4_19_hardened.mba6x_bl)
- linuxPackages_4_19_hardened.rtl8812au (linuxKernel.packages.linux_4_19_hardened.rtl8812au)
- linuxPackages_4_19_hardened.rtl8821au (linuxKernel.packages.linux_4_19_hardened.rtl8821au)
- linuxPackages_4_19_hardened.rtl88x2bu (linuxKernel.packages.linux_4_19_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_10.mba6x_bl
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxKernel.packages.linux_5_10.rtl8821au
- linuxKernel.packages.linux_5_10.rtl88x2bu
- linuxPackages_5_10_hardened.mba6x_bl (linuxKernel.packages.linux_5_10_hardened.mba6x_bl)
- linuxPackages_5_10_hardened.rtl8812au (linuxKernel.packages.linux_5_10_hardened.rtl8812au)
- linuxPackages_5_10_hardened.rtl8821au (linuxKernel.packages.linux_5_10_hardened.rtl8821au)
- linuxPackages_5_10_hardened.rtl88x2bu (linuxKernel.packages.linux_5_10_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_5_15.mba6x_bl
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxKernel.packages.linux_5_15.rtl8821au
- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxPackages_5_15_hardened.lttng-modules (linuxKernel.packages.linux_5_15_hardened.lttng-modules)
- linuxPackages_5_15_hardened.mba6x_bl (linuxKernel.packages.linux_5_15_hardened.mba6x_bl)
- linuxPackages_5_15_hardened.rtl8812au (linuxKernel.packages.linux_5_15_hardened.rtl8812au)
- linuxPackages_5_15_hardened.rtl8821au (linuxKernel.packages.linux_5_15_hardened.rtl8821au)
- linuxPackages_5_15_hardened.rtl88x2bu (linuxKernel.packages.linux_5_15_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_4.mba6x_bl
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxKernel.packages.linux_5_4.rtl8821au
- linuxKernel.packages.linux_5_4.rtl88x2bu
- linuxPackages_5_4_hardened.mba6x_bl (linuxKernel.packages.linux_5_4_hardened.mba6x_bl)
- linuxPackages_5_4_hardened.rtl8812au (linuxKernel.packages.linux_5_4_hardened.rtl8812au)
- linuxPackages_5_4_hardened.rtl8821au (linuxKernel.packages.linux_5_4_hardened.rtl8821au)
- linuxPackages_5_4_hardened.rtl88x2bu (linuxKernel.packages.linux_5_4_hardened.rtl88x2bu)
- linuxPackages.lttng-modules (linuxKernel.packages.linux_6_1.lttng-modules)
- linuxPackages_hardened.lttng-modules (linuxPackages_6_1_hardened.lttng-modules)
- linuxKernel.packages.linux_6_3.lttng-modules
- linuxPackages_6_3_hardened.lttng-modules (linuxKernel.packages.linux_6_3_hardened.lttng-modules)
- linuxPackages_latest.lttng-modules (linuxKernel.packages.linux_6_4.lttng-modules)
- linuxPackages_latest.rtl8812au (linuxKernel.packages.linux_6_4.rtl8812au)
- linuxPackages_latest.rtl8821au (linuxKernel.packages.linux_6_4.rtl8821au)
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_6_4.rtl88x2bu)
- linuxPackages_6_4_hardened.lttng-modules (linuxKernel.packages.linux_6_4_hardened.lttng-modules)
- linuxPackages_6_4_hardened.rtl8812au (linuxKernel.packages.linux_6_4_hardened.rtl8812au)
- linuxPackages_6_4_hardened.rtl8821au (linuxKernel.packages.linux_6_4_hardened.rtl8821au)
- linuxPackages_6_4_hardened.rtl88x2bu (linuxKernel.packages.linux_6_4_hardened.rtl88x2bu)
- linuxPackages_latest-libre.lttng-modules (linuxKernel.packages.linux_latest_libre.lttng-modules)
- linuxPackages_latest-libre.rtl8812au (linuxKernel.packages.linux_latest_libre.rtl8812au)
- linuxPackages_latest-libre.rtl8821au (linuxKernel.packages.linux_latest_libre.rtl8821au)
- linuxPackages_latest-libre.rtl88x2bu (linuxKernel.packages.linux_latest_libre.rtl88x2bu)
- linuxPackages-libre.lttng-modules (linuxKernel.packages.linux_libre.lttng-modules)
- linuxPackages_testing_bcachefs.rtl8812au (linuxKernel.packages.linux_testing_bcachefs.rtl8812au)
- linuxPackages_testing_bcachefs.rtl8821au (linuxKernel.packages.linux_testing_bcachefs.rtl8821au)
- linuxPackages_testing_bcachefs.rtl88x2bu (linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu)
