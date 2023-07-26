From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] linuxPackages.{mba6x_bl,rtl8812au,rtl8821au,.rtl88x2bu,lttng-modules}: update to latest version
Date: Wed, 26 Jul 2023 00:59:29 +0000
Message-ID: <245464.c1650807581@nixpkgs.nixlore.dev>
In-Reply-To: <245464@nixpkgs.nixlore.dev>
References: <245464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245464#issuecomment-1650807581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245464` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.lttng-modules
- linuxKernel.packages.linux_5_10_hardened.lttng-modules
- linuxKernel.packages.linux_5_4.lttng-modules
- linuxKernel.packages.linux_5_4_hardened.lttng-modules

  31 packages failed to build:

- linuxKernel.packages.linux_6_1.mba6x_bl
- linuxKernel.packages.linux_6_1.rtl8812au
- linuxKernel.packages.linux_6_1.rtl8821au
- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxKernel.packages.linux_hardened.mba6x_bl (linuxKernel.packages.linux_6_1_hardened.mba6x_bl)
- linuxKernel.packages.linux_hardened.rtl8812au (linuxKernel.packages.linux_6_1_hardened.rtl8812au)
- linuxKernel.packages.linux_hardened.rtl8821au (linuxKernel.packages.linux_6_1_hardened.rtl8821au)
- linuxKernel.packages.linux_hardened.rtl88x2bu (linuxKernel.packages.linux_6_1_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_3.mba6x_bl
- linuxKernel.packages.linux_6_3.rtl8812au
- linuxKernel.packages.linux_6_3.rtl8821au
- linuxKernel.packages.linux_6_3.rtl88x2bu
- linuxKernel.packages.linux_6_3_hardened.mba6x_bl
- linuxKernel.packages.linux_6_3_hardened.rtl8812au
- linuxKernel.packages.linux_6_3_hardened.rtl8821au
- linuxKernel.packages.linux_6_3_hardened.rtl88x2bu
- linuxKernel.packages.linux_6_4.mba6x_bl
- linuxKernel.packages.linux_6_4_hardened.mba6x_bl
- linuxKernel.packages.linux_latest_libre.mba6x_bl
- linuxKernel.packages.linux_libre.mba6x_bl
- linuxKernel.packages.linux_libre.rtl8812au
- linuxKernel.packages.linux_libre.rtl8821au
- linuxKernel.packages.linux_libre.rtl88x2bu
- linuxKernel.packages.linux_lqx.mba6x_bl
- linuxKernel.packages.linux_testing_bcachefs.mba6x_bl
- linuxKernel.packages.linux_xanmod.mba6x_bl
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod.rtl8821au
- linuxKernel.packages.linux_xanmod.rtl88x2bu
- linuxKernel.packages.linux_xanmod_latest.mba6x_bl (linuxKernel.packages.linux_xanmod_stable.mba6x_bl)
- linuxKernel.packages.linux_zen.mba6x_bl

  80 packages built:

- linuxKernel.packages.linux_4_14.lttng-modules
- linuxKernel.packages.linux_4_14.mba6x_bl
- linuxKernel.packages.linux_4_14.rtl8812au
- linuxKernel.packages.linux_4_14.rtl8821au
- linuxKernel.packages.linux_4_14.rtl88x2bu
- linuxKernel.packages.linux_4_14_hardened.lttng-modules
- linuxKernel.packages.linux_4_14_hardened.mba6x_bl
- linuxKernel.packages.linux_4_14_hardened.rtl8812au
- linuxKernel.packages.linux_4_14_hardened.rtl8821au
- linuxKernel.packages.linux_4_14_hardened.rtl88x2bu
- linuxKernel.packages.linux_4_19.lttng-modules
- linuxKernel.packages.linux_4_19.mba6x_bl
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxKernel.packages.linux_4_19.rtl8821au
- linuxKernel.packages.linux_4_19.rtl88x2bu
- linuxKernel.packages.linux_4_19_hardened.lttng-modules
- linuxKernel.packages.linux_4_19_hardened.mba6x_bl
- linuxKernel.packages.linux_4_19_hardened.rtl8812au
- linuxKernel.packages.linux_4_19_hardened.rtl8821au
- linuxKernel.packages.linux_4_19_hardened.rtl88x2bu
- linuxKernel.packages.linux_5_10.mba6x_bl
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxKernel.packages.linux_5_10.rtl8821au
- linuxKernel.packages.linux_5_10.rtl88x2bu
- linuxKernel.packages.linux_5_10_hardened.mba6x_bl
- linuxKernel.packages.linux_5_10_hardened.rtl8812au
- linuxKernel.packages.linux_5_10_hardened.rtl8821au
- linuxKernel.packages.linux_5_10_hardened.rtl88x2bu
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_5_15.mba6x_bl
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxKernel.packages.linux_5_15.rtl8821au
- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxKernel.packages.linux_5_15_hardened.lttng-modules
- linuxKernel.packages.linux_5_15_hardened.mba6x_bl
- linuxKernel.packages.linux_5_15_hardened.rtl8812au
- linuxKernel.packages.linux_5_15_hardened.rtl8821au
- linuxKernel.packages.linux_5_15_hardened.rtl88x2bu
- linuxKernel.packages.linux_5_4.mba6x_bl
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxKernel.packages.linux_5_4.rtl8821au
- linuxKernel.packages.linux_5_4.rtl88x2bu
- linuxKernel.packages.linux_5_4_hardened.mba6x_bl
- linuxKernel.packages.linux_5_4_hardened.rtl8812au
- linuxKernel.packages.linux_5_4_hardened.rtl8821au
- linuxKernel.packages.linux_5_4_hardened.rtl88x2bu
- linuxKernel.packages.linux_6_1.lttng-modules
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_6_1_hardened.lttng-modules)
- linuxKernel.packages.linux_6_3.lttng-modules
- linuxKernel.packages.linux_6_3_hardened.lttng-modules
- linuxKernel.packages.linux_6_4.lttng-modules
- linuxKernel.packages.linux_6_4.rtl8812au
- linuxKernel.packages.linux_6_4.rtl8821au
- linuxKernel.packages.linux_6_4.rtl88x2bu
- linuxKernel.packages.linux_6_4_hardened.lttng-modules
- linuxKernel.packages.linux_6_4_hardened.rtl8812au
- linuxKernel.packages.linux_6_4_hardened.rtl8821au
- linuxKernel.packages.linux_6_4_hardened.rtl88x2bu
- linuxKernel.packages.linux_latest_libre.lttng-modules
- linuxKernel.packages.linux_latest_libre.rtl8812au
- linuxKernel.packages.linux_latest_libre.rtl8821au
- linuxKernel.packages.linux_latest_libre.rtl88x2bu
- linuxKernel.packages.linux_libre.lttng-modules
- linuxKernel.packages.linux_lqx.lttng-modules
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_lqx.rtl8821au
- linuxKernel.packages.linux_lqx.rtl88x2bu
- linuxKernel.packages.linux_testing_bcachefs.lttng-modules
- linuxKernel.packages.linux_testing_bcachefs.rtl8812au
- linuxKernel.packages.linux_testing_bcachefs.rtl8821au
- linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu
- linuxKernel.packages.linux_xanmod.lttng-modules
- linuxKernel.packages.linux_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_stable.lttng-modules)
- linuxKernel.packages.linux_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_stable.rtl8812au)
- linuxKernel.packages.linux_xanmod_latest.rtl8821au (linuxKernel.packages.linux_xanmod_stable.rtl8821au)
- linuxKernel.packages.linux_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_stable.rtl88x2bu)
- linuxKernel.packages.linux_zen.lttng-modules
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl8821au
- linuxKernel.packages.linux_zen.rtl88x2bu
