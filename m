From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.0.6 -> 7.0.8; fix kernel 6.3 module
Date: Fri, 19 May 2023 16:47:57 +0000
Message-ID: <232770.c1554886303@nixpkgs.nixlore.dev>
In-Reply-To: <232770@nixpkgs.nixlore.dev>
References: <232770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232770#issuecomment-1554886303
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232770` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions

  49 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_2.virtualbox
- linuxKernel.packages.linux_6_2.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_3.virtualbox
- linuxKernel.packages.linux_6_3.virtualboxGuestAdditions
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_lqx.virtualboxGuestAdditions
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions)
- linuxKernel.packages.linux_zen.virtualbox
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---

2 kernel-hardened 5.4 modules are now failing, but newer kernels modules no longer fails (fixes 20 Hydra failures for ZHF).
