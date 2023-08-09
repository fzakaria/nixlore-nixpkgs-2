From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_rpi4,linuxKernel.kernels.linux_rpi3,linuxKernel.kernels.linux_rpi2,linuxKernel.kernels.linux_rpi1: Disable KUNIT when building the Raspberry Pi kernel
Date: Wed, 09 Aug 2023 10:14:24 +0000
Message-ID: <239633.c1671050160@nixpkgs.nixlore.dev>
In-Reply-To: <239633@nixpkgs.nixlore.dev>
References: <239633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239633#issuecomment-1671050160
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #247826 

Maybe can you retarget this to nixos 23.05, since a raspberry pi kernel specific change would be welcome there (to not risk causing regressions in other kernels)
