From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: compile nvidia-uvm.ko with HMM support
Date: Wed, 14 Jul 2021 19:36:24 +0000
Message-ID: <130153.c880156305@nixpkgs.nixlore.dev>
In-Reply-To: <130153@nixpkgs.nixlore.dev>
References: <130153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130153#issuecomment-880156305
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130153` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- linuxPackages-libre.nvidia_x11
- linuxPackages-libre.nvidia_x11_beta
- linuxPackages-libre.nvidia_x11_legacy340
- linuxPackages-libre.nvidia_x11_legacy390
- linuxPackages-libre.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_4_14.nvidia_x11_legacy340
- linuxPackages_hardkernel_4_14.nvidia_x11_legacy390
- linuxPackages_hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_latest-libre.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11_beta
- linuxPackages_latest-libre.nvidia_x11_legacy340
- linuxPackages_latest-libre.nvidia_x11_legacy390
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta

  22 packages failed to build:

- linuxPackages.nvidia_x11_legacy340 (linuxPackages_5_10.nvidia_x11_legacy340)
- linuxPackages_5_12.nvidia_x11_legacy340
- linuxPackages_5_12.nvidia_x11_vulkan_beta
- linuxPackages_5_13.nvidia_x11 (linuxPackages_latest.nvidia_x11)
- linuxPackages_5_13.nvidia_x11_legacy340 (linuxPackages_latest.nvidia_x11_legacy340)
- linuxPackages_5_13.nvidia_x11_legacy390 (linuxPackages_latest.nvidia_x11_legacy390)
- linuxPackages_5_13.nvidia_x11_vulkan_beta (linuxPackages_latest.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11_legacy340
- linuxPackages_latest_hardened.nvidia_x11_legacy340
- linuxPackages_latest_hardened.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod.nvidia_x11_legacy390
- linuxPackages_xanmod.nvidia_x11_vulkan_beta
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_vulkan_beta

  55 packages built:

- bumblebee
- geekbench
- gwe
- linuxPackages.nvidia_x11 (linuxPackages_5_10.nvidia_x11)
- linuxPackages.nvidia_x11_beta (linuxPackages_5_10.nvidia_x11_beta)
- linuxPackages.nvidia_x11_legacy390 (linuxPackages_5_10.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_vulkan_beta (linuxPackages_5_10.nvidia_x11_vulkan_beta)
- linuxPackages_4_14.nvidia_x11
- linuxPackages_4_14.nvidia_x11_beta
- linuxPackages_4_14.nvidia_x11_legacy340
- linuxPackages_4_14.nvidia_x11_legacy390
- linuxPackages_4_14.nvidia_x11_vulkan_beta
- linuxPackages_4_19.nvidia_x11
- linuxPackages_4_19.nvidia_x11_beta
- linuxPackages_4_19.nvidia_x11_legacy340
- linuxPackages_4_19.nvidia_x11_legacy390
- linuxPackages_4_19.nvidia_x11_vulkan_beta
- linuxPackages_4_4.nvidia_x11
- linuxPackages_4_4.nvidia_x11_beta
- linuxPackages_4_4.nvidia_x11_legacy340
- linuxPackages_4_4.nvidia_x11_legacy390
- linuxPackages_4_4.nvidia_x11_vulkan_beta
- linuxPackages_4_9.nvidia_x11
- linuxPackages_4_9.nvidia_x11_beta
- linuxPackages_4_9.nvidia_x11_legacy340
- linuxPackages_4_9.nvidia_x11_legacy390
- linuxPackages_4_9.nvidia_x11_vulkan_beta
- linuxPackages_5_12.nvidia_x11
- linuxPackages_5_12.nvidia_x11_beta
- linuxPackages_5_12.nvidia_x11_legacy390
- linuxPackages_5_13.nvidia_x11_beta (linuxPackages_latest.nvidia_x11_beta)
- linuxPackages_5_4.nvidia_x11
- linuxPackages_5_4.nvidia_x11_beta
- linuxPackages_5_4.nvidia_x11_legacy340
- linuxPackages_5_4.nvidia_x11_legacy390
- linuxPackages_5_4.nvidia_x11_vulkan_beta
- linuxPackages_hardened.nvidia_x11
- linuxPackages_hardened.nvidia_x11_beta
- linuxPackages_hardened.nvidia_x11_legacy390
- linuxPackages_hardened.nvidia_x11_vulkan_beta
- linuxPackages_latest_hardened.nvidia_x11
- linuxPackages_latest_hardened.nvidia_x11_beta
- linuxPackages_latest_hardened.nvidia_x11_legacy390
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_xanmod.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11
- linuxPackages_zen.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11_legacy390
- primus
- python38Packages.TheanoWithCuda
- python39Packages.TheanoWithCuda
- xpraWithNvenc
