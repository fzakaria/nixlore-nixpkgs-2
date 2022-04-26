From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: use 5.15 LTS for certain packages
Date: Tue, 26 Apr 2022 11:25:56 +0000
Message-ID: <170061.c1109677896@nixpkgs.nixlore.dev>
In-Reply-To: <170061@nixpkgs.nixlore.dev>
References: <170061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170061#issuecomment-1109677896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 170061` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  3 packages failed to build and already failed to build on hydra master:

- linuxPackages_4_14_hardened.virtualbox: log was empty
- linuxPackages_4_19_hardened.virtualbox: log was empty
- linuxPackages_5_4_hardened.virtualbox: log was empty

  4 packages failed to build and are new build failures:

- colmapWithCuda: log was empty
- (linuxKernel.packages.linux_4_14_hardened.virtualbox): log was empty
- (linuxKernel.packages.linux_4_19_hardened.virtualbox): log was empty
- (linuxKernel.packages.linux_5_4_hardened.virtualbox): log was empty

27 packages built:

- colmap
- golden-cheetah
- librecad
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_16.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_17.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- mendeley
- nixnote2
- nmapsi4
- qlandkartegt
- virtualbox
- virtualboxHardened
- virtualboxWithExtpack

---

Hardened kernel support is always a bit tricky and CUDA most likely failed to download for me like it almost always does. Merging.
