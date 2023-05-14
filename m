From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.8.1 -> 1.10.6; unbreak
Date: Sun, 14 May 2023 19:13:17 +0000
Message-ID: <231806.c1546979123@nixpkgs.nixlore.dev>
In-Reply-To: <231806@nixpkgs.nixlore.dev>
References: <231806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231806#issuecomment-1546979123
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!

---

Result of `nixpkgs-review pr 231806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.packages.linux_4_14_hardened.chipsec
- linuxKernel.packages.linux_4_14_hardened.chipsec.dist
- linuxKernel.packages.linux_4_19_hardened.chipsec
- linuxKernel.packages.linux_4_19_hardened.chipsec.dist
- linuxKernel.packages.linux_5_4_hardened.chipsec
- linuxKernel.packages.linux_5_4_hardened.chipsec.dist

  38 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_4_14.chipsec
- linuxKernel.packages.linux_4_14.chipsec.dist
- linuxKernel.packages.linux_4_19.chipsec
- linuxKernel.packages.linux_4_19.chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_10_hardened.chipsec
- linuxKernel.packages.linux_5_10_hardened.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_5_15_hardened.chipsec
- linuxKernel.packages.linux_5_15_hardened.chipsec.dist
- linuxKernel.packages.linux_5_4.chipsec
- linuxKernel.packages.linux_5_4.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_1_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_1_hardened.chipsec.dist)
- linuxKernel.packages.linux_6_2.chipsec
- linuxKernel.packages.linux_6_2.chipsec.dist
- linuxKernel.packages.linux_6_3.chipsec
- linuxKernel.packages.linux_6_3.chipsec.dist
- linuxKernel.packages.linux_latest_libre.chipsec
- linuxKernel.packages.linux_latest_libre.chipsec.dist
- linuxKernel.packages.linux_libre.chipsec
- linuxKernel.packages.linux_libre.chipsec.dist
- linuxKernel.packages.linux_lqx.chipsec
- linuxKernel.packages.linux_lqx.chipsec.dist
- linuxKernel.packages.linux_testing_bcachefs.chipsec
- linuxKernel.packages.linux_testing_bcachefs.chipsec.dist
- linuxKernel.packages.linux_xanmod.chipsec
- linuxKernel.packages.linux_xanmod.chipsec.dist
- linuxKernel.packages.linux_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_stable.chipsec)
- linuxKernel.packages.linux_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_stable.chipsec.dist)
- linuxKernel.packages.linux_zen.chipsec
- linuxKernel.packages.linux_zen.chipsec.dist
