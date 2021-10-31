From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.26 -> 6.1.28
Date: Sun, 31 Oct 2021 21:10:12 +0000
Message-ID: <143921.c955792036@nixpkgs.nixlore.dev>
In-Reply-To: <143921@nixpkgs.nixlore.dev>
References: <143921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143921#issuecomment-955792036
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 143921` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.hardkernel_4_14.virtualboxGuestAdditions
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions

  4 packages failed to build:

- linuxPackages_hardened.virtualbox (linuxPackages_5_10_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_5_10_hardened.virtualboxGuestAdditions)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)

  35 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14.virtualboxGuestAdditions
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxPackages_4_14_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_4_14_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxPackages_4_19_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_4_4.virtualbox
- linuxKernel.packages.linux_4_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_4_9.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_10.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10.virtualboxGuestAdditions)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_14.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_5_14.virtualboxGuestAdditions)
- linuxPackages_5_14_hardened.virtualbox (linuxKernel.packages.linux_5_14_hardened.virtualbox)
- linuxPackages_5_14_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_14_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages_5_4_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
