From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvdo: 8.2.0.2 -> 8.2.1.6; unbreak
Date: Sun, 14 May 2023 09:13:13 +0000
Message-ID: <231813.c1546851817@nixpkgs.nixlore.dev>
In-Reply-To: <231813@nixpkgs.nixlore.dev>
References: <231813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231813#issuecomment-1546851817
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231813` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages failed to build:

- linuxKernel.packages.linux_4_14.kvdo
- linuxKernel.packages.linux_4_14_hardened.kvdo
- linuxKernel.packages.linux_4_19.kvdo
- linuxKernel.packages.linux_4_19_hardened.kvdo
- linuxKernel.packages.linux_5_10.kvdo
- linuxKernel.packages.linux_5_10_hardened.kvdo
- linuxKernel.packages.linux_5_4.kvdo
- linuxKernel.packages.linux_5_4_hardened.kvdo
- linuxKernel.packages.linux_6_1.kvdo
- linuxKernel.packages.linux_hardened.kvdo (linuxKernel.packages.linux_6_1_hardened.kvdo)
- linuxKernel.packages.linux_6_2.kvdo
- linuxKernel.packages.linux_6_3.kvdo
- linuxKernel.packages.linux_latest_libre.kvdo
- linuxKernel.packages.linux_libre.kvdo
- linuxKernel.packages.linux_lqx.kvdo
- linuxKernel.packages.linux_testing_bcachefs.kvdo
- linuxKernel.packages.linux_xanmod.kvdo
- linuxKernel.packages.linux_xanmod_latest.kvdo (linuxKernel.packages.linux_xanmod_stable.kvdo)
- linuxKernel.packages.linux_zen.kvdo

  2 packages built:

- linuxKernel.packages.linux_5_15.kvdo
- linuxKernel.packages.linux_5_15_hardened.kvdo

---

This fixes linux_5_15 module.

The other failing version are already marked as broken. I'm going to try to update kvdo module to see if it fixes newer kernels.
