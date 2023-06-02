From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.0.6 -> 7.0.8; fix kernel 6.3 module
Date: Fri, 02 Jun 2023 11:52:53 +0000
Message-ID: <232770.c1573611618@nixpkgs.nixlore.dev>
In-Reply-To: <232770@nixpkgs.nixlore.dev>
References: <232770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232770#issuecomment-1573611618
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232770` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.hardkernel_4_14.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_2.virtualbox
- linuxKernel.packages.linux_6_2.virtualboxGuestAdditions
- linuxPackages_4_14_hardened.virtualbox
- linuxPackages_4_14_hardened.virtualboxGuestAdditions
- linuxPackages_4_19_hardened.virtualbox
- linuxPackages_4_19_hardened.virtualboxGuestAdditions
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_5_4_hardened.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions

  2 packages failed to build:

- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  41 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxPackages_5_15_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualbox (linuxPackages_6_1_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_1_hardened.virtualboxGuestAdditions)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_3.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_3.virtualboxGuestAdditions)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions (linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions ,linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
