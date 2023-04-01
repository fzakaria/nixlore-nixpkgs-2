From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 13:15:16 +0000
Message-ID: <223939.c1492968148@nixpkgs.nixlore.dev>
In-Reply-To: <223939@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#issuecomment-1492968148
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  5 packages failed to build:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open

  95 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_production
- linuxKernel.packages.linux_4_14.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_14.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_14.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_14.nvidia_x11_production_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19.nvidia_x11_production
- linuxKernel.packages.linux_4_19.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10.nvidia_x11_production
- linuxKernel.packages.linux_5_10.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production
- linuxKernel.packages.linux_5_15.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4.nvidia_x11_production
- linuxKernel.packages.linux_5_4.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production
- linuxKernel.packages.linux_6_1.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_hardened.nvidia_x11_production (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_2.nvidia_x11_production
- linuxKernel.packages.linux_6_2.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_2.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_2.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_2.nvidia_x11_production_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_libre.nvidia_x11_production
- linuxKernel.packages.linux_libre.nvidia_x11_production.bin
- linuxKernel.packages.linux_libre.nvidia_x11_production.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_production.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11_production
- linuxKernel.packages.linux_lqx.nvidia_x11_production.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_production.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_production.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production.firmware
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production.lib32
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_production
- linuxKernel.packages.linux_zen.nvidia_x11_production.bin
- linuxKernel.packages.linux_zen.nvidia_x11_production.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_production.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
