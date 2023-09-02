From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_vulkan_beta: 535.43.08 -> 535.43.09
Date: Sat, 02 Sep 2023 15:04:23 +0000
Message-ID: <252950.c1703858322@nixpkgs.nixlore.dev>
In-Reply-To: <252950@nixpkgs.nixlore.dev>
References: <252950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252950#issuecomment-1703858322
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252950` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open

  105 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_4.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_5.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_5.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_5.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_5.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_5.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
