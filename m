From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.104.05 -> 535.113.01
Date: Thu, 21 Sep 2023 18:40:53 +0000
Message-ID: <256551.c1730111685@nixpkgs.nixlore.dev>
In-Reply-To: <256551@nixpkgs.nixlore.dev>
References: <256551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256551#issuecomment-1730111685
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 256551` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- heroic
- mangohud
- mangohud.doc
- mangohud.man
- monitor
- nvfancontrol
- psensor

  112 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11.bin
- linuxKernel.packages.linux_4_14.nvidia_x11.firmware
- linuxKernel.packages.linux_4_14.nvidia_x11.lib32
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11.bin
- linuxKernel.packages.linux_4_19.nvidia_x11.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11.bin
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_4.nvidia_x11
- linuxKernel.packages.linux_6_4.nvidia_x11.bin
- linuxKernel.packages.linux_6_4.nvidia_x11.firmware
- linuxKernel.packages.linux_6_4.nvidia_x11.lib32
- linuxKernel.packages.linux_6_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_5.nvidia_x11
- linuxKernel.packages.linux_6_5.nvidia_x11.bin
- linuxKernel.packages.linux_6_5.nvidia_x11.firmware
- linuxKernel.packages.linux_6_5.nvidia_x11.lib32
- linuxKernel.packages.linux_6_5.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11.bin
- linuxKernel.packages.linux_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.firmware
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.lib32
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- xpraWithNvenc
- xpraWithNvenc.dist
