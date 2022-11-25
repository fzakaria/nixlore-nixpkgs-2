From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix unused option warnings on 5.x kernels
Date: Fri, 25 Nov 2022 18:05:00 +0000
Message-ID: <202460.c1327759091@nixpkgs.nixlore.dev>
In-Reply-To: <202460@nixpkgs.nixlore.dev>
References: <202460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202460#issuecomment-1327759091
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202460` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- linuxKernel.kernels.linux_4_14_hardened
- linuxKernel.kernels.linux_4_19_hardened
- linuxKernel.kernels.linux_libre
- linuxKernel.kernels.linux_rt_5_4

  16 packages built:

- linuxKernel.kernels.linux_4_14
- linuxKernel.kernels.linux_4_19
- linuxKernel.kernels.linux_5_10
- linuxKernel.kernels.linux_5_10_hardened
- linuxKernel.kernels.linux_5_15
- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_5_15_hardened)
- linuxKernel.kernels.linux_5_4
- linuxKernel.kernels.linux_6_0
- linuxKernel.kernels.linux_6_0_hardened
- linuxKernel.kernels.linux_latest_libre
- linuxKernel.kernels.linux_lqx
- linuxKernel.kernels.linux_rt_5_10
- linuxKernel.kernels.linux_testing_bcachefs
- linuxKernel.kernels.linux_xanmod
- linuxKernel.kernels.linux_xanmod_latest (linuxKernel.kernels.linux_xanmod_stable)
- linuxKernel.kernels.linux_zen
