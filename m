From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 515.43.04 -> 525.53
Date: Sat, 12 Nov 2022 13:26:00 +0000
Message-ID: <200706.c1312478133@nixpkgs.nixlore.dev>
In-Reply-To: <200706@nixpkgs.nixlore.dev>
References: <200706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200706#issuecomment-1312478133
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the proprietary kernel module is currently incompatible with the `X86_KERNEL_IBT` kernel option. See [NVIDIA/open-gpu-kernel-modules#256 (comment)](https://github.com/NVIDIA/open-gpu-kernel-modules/issues/256#issuecomment-1310642119)
> 
> Should I make an issue to track it?, since that means we'll need to add the `ibt=off` cmdline option if linux 6.2 launches and the driver hasn't been patched yet.

6.2 is a future story, which makes sense to be treated in a future PR. My suggestions would be (for something smaller) to mark them broken for kernels greater than 6.1, like ZFS does.
