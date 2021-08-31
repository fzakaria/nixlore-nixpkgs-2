From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvidia-x11: improve support for clang-built kernel
Date: Tue, 31 Aug 2021 00:04:42 +0000
Message-ID: <136247.c908790151@nixpkgs.nixlore.dev>
In-Reply-To: <136247@nixpkgs.nixlore.dev>
References: <136247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136247#issuecomment-908790151
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136247` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxPackages-libre.nvidia_x11
- linuxPackages-libre.nvidia_x11_beta
- linuxPackages-libre.nvidia_x11_legacy340
- linuxPackages-libre.nvidia_x11_legacy390
- linuxPackages-libre.nvidia_x11_vulkan_beta
- linuxPackages_latest-libre.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11_beta
- linuxPackages_latest-libre.nvidia_x11_legacy340
- linuxPackages_latest-libre.nvidia_x11_legacy390
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta

  22 packages failed to build:

- linuxPackages.nvidia_x11_legacy340
- linuxPackages_hardened.nvidia_x11_legacy340 (linuxPackages_5_10_hardened.nvidia_x11_legacy340)
- linuxPackages_5_13.nvidia_x11_legacy340
- linuxPackages_5_13.nvidia_x11_legacy390
- linuxPackages_5_13.nvidia_x11_vulkan_beta
- linuxPackages_5_14.nvidia_x11_beta
- linuxPackages_5_14.nvidia_x11_legacy340
- linuxPackages_5_14.nvidia_x11_legacy390
- linuxPackages_5_14.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod.nvidia_x11_legacy390
- linuxPackages_xanmod.nvidia_x11_vulkan_beta
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_vulkan_beta
- nixos-install-tools

  69 packages built:

- bumblebee
- geekbench
- gwe
- linuxPackages.nvidia_x11
- linuxPackages.nvidia_x11_beta
- linuxPackages.nvidia_x11_legacy390
- linuxPackages.nvidia_x11_vulkan_beta
- linuxPackages_4_14.nvidia_x11
- linuxPackages_4_14.nvidia_x11_beta
- linuxPackages_4_14.nvidia_x11_legacy340
- linuxPackages_4_14.nvidia_x11_legacy390
- linuxPackages_4_14.nvidia_x11_vulkan_beta
- linuxPackages_4_14_hardened.nvidia_x11
- linuxPackages_4_14_hardened.nvidia_x11_beta
- linuxPackages_4_14_hardened.nvidia_x11_legacy340
- linuxPackages_4_14_hardened.nvidia_x11_legacy390
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta
- linuxPackages_4_19.nvidia_x11
- linuxPackages_4_19.nvidia_x11_beta
- linuxPackages_4_19.nvidia_x11_legacy340
- linuxPackages_4_19.nvidia_x11_legacy390
- linuxPackages_4_19.nvidia_x11_vulkan_beta
- linuxPackages_4_19_hardened.nvidia_x11
- linuxPackages_4_19_hardened.nvidia_x11_beta
- linuxPackages_4_19_hardened.nvidia_x11_legacy340
- linuxPackages_4_19_hardened.nvidia_x11_legacy390
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta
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
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_10_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_10_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_13.nvidia_x11
- linuxPackages_5_13.nvidia_x11_beta
- linuxPackages_5_14.nvidia_x11
- linuxPackages_5_4.nvidia_x11
- linuxPackages_5_4.nvidia_x11_beta
- linuxPackages_5_4.nvidia_x11_legacy340
- linuxPackages_5_4.nvidia_x11_legacy390
- linuxPackages_5_4.nvidia_x11_vulkan_beta
- linuxPackages_5_4_hardened.nvidia_x11
- linuxPackages_5_4_hardened.nvidia_x11_beta
- linuxPackages_5_4_hardened.nvidia_x11_legacy340
- linuxPackages_5_4_hardened.nvidia_x11_legacy390
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11
- linuxPackages_zen.nvidia_x11_beta
- mangohud
- nvfancontrol
- primus
- psensor
- python38Packages.TheanoWithCuda
- python39Packages.TheanoWithCuda
- xpraWithNvenc
