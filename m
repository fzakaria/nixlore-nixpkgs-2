From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 08:16:10 +0000
Message-ID: <172660.c1124673381@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1124673381
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172660` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390

  1 package blacklisted:

- nixos-install-tools

  6 packages failed to build:

- linuxKernel.packages.linux_5_17.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta

  121 packages built:

- bumblebee
- geekbench
- geekbench4
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11_beta
- linuxKernel.packages.linux_4_9.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_9.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_17.nvidia_x11
- linuxKernel.packages.linux_5_17.nvidia_x11_beta
- linuxKernel.packages.linux_5_17.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_17.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470
- primus
- xpraWithNvenc
