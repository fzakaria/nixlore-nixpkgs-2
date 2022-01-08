From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 390.143 -> 390.147
Date: Sat, 08 Jan 2022 17:18:45 +0000
Message-ID: <153886.c1008069350@nixpkgs.nixlore.dev>
In-Reply-To: <153886@nixpkgs.nixlore.dev>
References: <153886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153886#issuecomment-1008069350
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 153886` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390

  1 package failed to build:

- bumblebee

  20 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxPackages_4_14_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxPackages_4_19_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_4_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy390
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy390)
- linuxPackages_5_15_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxPackages_5_4_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390)
- linuxPackages_latest-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390)
- linuxPackages-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_libre.nvidia_x11_legacy390)
- linuxPackages_lqx.nvidia_x11_legacy390 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy390)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_zen.nvidia_x11_legacy390 (linuxKernel.packages.linux_zen.nvidia_x11_legacy390)
- mangohud
- primus

---

The updated driver seems to work fine on a machine and do not break anything (https://bumblebee-project.org/ is currently down).
