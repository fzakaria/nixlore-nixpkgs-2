From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.36 -> 6.1.40
Date: Wed, 19 Oct 2022 15:57:17 +0000
Message-ID: <196570.c1284238287@nixpkgs.nixlore.dev>
In-Reply-To: <196570@nixpkgs.nixlore.dev>
References: <196570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196570#issuecomment-1284238287
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196570` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions

  49 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14.virtualboxGuestAdditions
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxPackages_4_14_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_4_14_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxPackages_4_19_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_4_9.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_5_15_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_19.virtualbox
- linuxKernel.packages.linux_5_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_19_hardened.virtualbox
- linuxKernel.packages.linux_5_19_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_0.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_0.virtualboxGuestAdditions)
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
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions)
- linuxPackages_xanmod_stable.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxPackages_xanmod_stable.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_xanmod_tt.virtualbox (linuxKernel.packages.linux_xanmod_tt.virtualbox)
- linuxPackages_xanmod_tt.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_tt.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
