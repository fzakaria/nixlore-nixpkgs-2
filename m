From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.broadcom_sta: fix build for Linux 5.18
Date: Mon, 06 Jun 2022 08:25:41 +0000
Message-ID: <176519.c1147185302@nixpkgs.nixlore.dev>
In-Reply-To: <176519@nixpkgs.nixlore.dev>
References: <176519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176519#issuecomment-1147185302
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 176519` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
>   2 packages failed to build:
>
>
- linuxKernel.packages.linux_5_18.broadcom_sta
>
- linuxKernel.packages.linux_latest_libre.broadcom_sta
>
>
>
>   19 packages built:
>
>
- linuxKernel.packages.linux_4_14.broadcom_sta
>
- linuxKernel.packages.linux_4_14_hardened.broadcom_sta
>
- linuxKernel.packages.linux_4_19.broadcom_sta
>
- linuxKernel.packages.linux_4_19_hardened.broadcom_sta
>
- linuxKernel.packages.linux_4_9.broadcom_sta
>
- linuxKernel.packages.linux_5_10.broadcom_sta
>
- linuxKernel.packages.linux_5_10_hardened.broadcom_sta
>
- linuxKernel.packages.linux_5_15.broadcom_sta
>
- linuxKernel.packages.linux_hardened.broadcom_sta (linuxKernel.packages.linux_5_15_hardened.broadcom_sta)
>
- linuxKernel.packages.linux_5_17.broadcom_sta
>
- linuxKernel.packages.linux_5_17_hardened.broadcom_sta
>
- linuxKernel.packages.linux_5_4.broadcom_sta
>
- linuxKernel.packages.linux_5_4_hardened.broadcom_sta
>
- linuxKernel.packages.linux_libre.broadcom_sta
>
- linuxKernel.packages.linux_lqx.broadcom_sta
>
- linuxKernel.packages.linux_testing_bcachefs.broadcom_sta
>
- linuxKernel.packages.linux_xanmod.broadcom_sta
>
- linuxKernel.packages.linux_xanmod_latest.broadcom_sta
>
- linuxKernel.packages.linux_zen.broadcom_sta
>
>
>

Fails to build due to `-Werror`, works fine on another 5.18 kernel with it off.
