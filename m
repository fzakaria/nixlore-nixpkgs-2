From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-watcom-*: bump v2, improve bin meta, passthru.prettyName for wrapper
Date: Wed, 03 Aug 2022 21:39:54 +0000
Message-ID: <185026.c1204512484@nixpkgs.nixlore.dev>
In-Reply-To: <185026@nixpkgs.nixlore.dev>
References: <185026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185026#issuecomment-1204512484
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 185026` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_testing_bcachefs.virtualbox

  1 package failed to build:

- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)

  28 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_18.virtualbox
- linuxPackages_5_18_hardened.virtualbox (linuxKernel.packages.linux_5_18_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_19.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox)
- linuxPackages_xanmod_tt.virtualbox (linuxKernel.packages.linux_xanmod_tt.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- open-watcom-bin
- open-watcom-bin-unwrapped
- open-watcom-v2
- open-watcom-v2-unwrapped
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

---

Failure looks like it also exists on Hydra, so not new: https://hydra.nixos.org/build/186093689
