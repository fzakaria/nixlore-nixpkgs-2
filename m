From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linuxKernel.kernels: updates
Date: Tue, 01 Nov 2022 10:01:56 +0000
Message-ID: <198777.c1298295761@nixpkgs.nixlore.dev>
In-Reply-To: <198777@nixpkgs.nixlore.dev>
References: <198777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198777#issuecomment-1298295761
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
- linuxKernel.kernels.linux_4_14
>
- linuxKernel.kernels.linux_4_14_hardened
>
- linuxKernel.kernels.linux_4_19
>
- linuxKernel.kernels.linux_4_19_hardened
>
- linuxKernel.kernels.linux_4_9
>
- linuxKernel.kernels.linux_5_10
>
- linuxKernel.kernels.linux_5_10_hardened (linuxKernel.packages.linux_5_10_hardened.kernel)
>
- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_5_15_hardened,linuxKernel.packages.linux_5_15_hardened.kernel,linuxKernel.packages.linux_hardened.kernel)
>
- linuxKernel.kernels.linux_5_19
>
- linuxKernel.kernels.linux_5_19_hardened (linuxKernel.packages.linux_5_19_hardened.kernel)
>
- linuxKernel.kernels.linux_5_4
>
- linuxKernel.kernels.linux_6_0
>
- linuxKernel.kernels.linux_6_0_hardened (linuxKernel.packages.linux_6_0_hardened.kernel)

hmm of these the only failure related to pahole should be linux_5_19, the rest successfully did build on hydra while the patch was originally merged.
I'm curious what went wrong...

(definitely happy to wait for 5.19 to be dropped as I had suggested though, newer pahole brings a couple of improvements but nothing worth rushing the upgrade)
