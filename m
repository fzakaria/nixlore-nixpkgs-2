From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nvidia=5Fx11:_390.151_=E2=86=92_390.154,_470.12?= =?utf-8?q?9.06_=E2=86=92_470.141.03,_515.57_=E2=86=92_515.65.01?=
Date: Wed, 03 Aug 2022 10:22:06 +0000
Message-ID: <184980.c1203761849@nixpkgs.nixlore.dev>
In-Reply-To: <184980@nixpkgs.nixlore.dev>
References: <184980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1203761849
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 184980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_18.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_18_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxPackages_5_18_hardened.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470
- linuxPackages_latest-libre.nvidia_x11_legacy390
- linuxPackages_latest.nvidia_x11_legacy390
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470
- linuxPackages_xanmod_latest.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_legacy390

  3 packages failed to build:

- bumblebee
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)

  65 packages built:

- bottles
- geekbench (geekbench5)
- geekbench4
- gl-gsync-demo
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11)
- linuxPackages_4_14_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390)
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11)
- linuxPackages_4_19_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390)
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11)
- linuxPackages_5_10_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_5_10_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11)
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_15_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_15_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_5_15_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_18.nvidia_x11
- linuxKernel.packages.linux_5_18.nvidia_x11_legacy470
- linuxPackages_5_18_hardened.nvidia_x11 (linuxKernel.packages.linux_5_18_hardened.nvidia_x11)
- linuxPackages_5_18_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_18_hardened.nvidia_x11_legacy470)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_19.nvidia_x11)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_19.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11)
- linuxPackages_5_4_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390)
- linuxPackages_5_4_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11)
- linuxPackages-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_libre.nvidia_x11_legacy390)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11)
- linuxPackages_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470)
- linuxPackages_xanmod_tt.nvidia_x11 (linuxKernel.packages.linux_xanmod_tt.nvidia_x11)
- linuxPackages_xanmod_tt.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_legacy390)
- linuxPackages_xanmod_tt.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- mangohud
- monitor
- nvfancontrol
- primus
- psensor
- xpraWithNvenc
