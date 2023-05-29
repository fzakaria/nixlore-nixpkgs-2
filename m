From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc71_laptop: 2022-06-01 -> 2023-03-02; fix kernel 6.3
Date: Mon, 29 May 2023 08:39:14 +0000
Message-ID: <234383.c1566767158@nixpkgs.nixlore.dev>
In-Reply-To: <234383@nixpkgs.nixlore.dev>
References: <234383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234383#issuecomment-1566767158
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.qc71_laptop
- linuxKernel.packages.linux_4_14_hardened.qc71_laptop
- linuxKernel.packages.linux_4_19_hardened.qc71_laptop
- linuxKernel.packages.linux_5_4_hardened.qc71_laptop
- linuxPackages_4_14_hardened.qc71_laptop
- linuxPackages_4_19_hardened.qc71_laptop
- linuxPackages_5_4_hardened.qc71_laptop
- linuxPackages_hardkernel_latest.qc71_laptop

  3 packages failed to build:

- linuxKernel.packages.linux_4_14.qc71_laptop
- linuxKernel.packages.linux_4_19.qc71_laptop
- linuxPackages_latest-libre.qc71_laptop (linuxKernel.packages.linux_latest_libre.qc71_laptop)

  14 packages built:

- linuxKernel.packages.linux_5_10.qc71_laptop
- linuxPackages_5_10_hardened.qc71_laptop (linuxKernel.packages.linux_5_10_hardened.qc71_laptop)
- linuxKernel.packages.linux_5_15.qc71_laptop
- linuxPackages_5_15_hardened.qc71_laptop (linuxKernel.packages.linux_5_15_hardened.qc71_laptop)
- linuxKernel.packages.linux_5_4.qc71_laptop
- linuxPackages.qc71_laptop (linuxKernel.packages.linux_6_1.qc71_laptop)
- linuxPackages_hardened.qc71_laptop (linuxPackages_6_1_hardened.qc71_laptop)
- linuxPackages_latest.qc71_laptop (linuxKernel.packages.linux_6_3.qc71_laptop)
- linuxPackages-libre.qc71_laptop (linuxKernel.packages.linux_libre.qc71_laptop)
- linuxPackages_lqx.qc71_laptop (linuxKernel.packages.linux_lqx.qc71_laptop)
- linuxPackages_testing_bcachefs.qc71_laptop (linuxKernel.packages.linux_testing_bcachefs.qc71_laptop)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_xanmod_latest.qc71_laptop (linuxKernel.packages.linux_xanmod_latest.qc71_laptop ,linuxPackages_xanmod_stable.qc71_laptop)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)

---

linux_4_14, linux_4_19 and linuxPackages_latest-libre are already failing on master.
