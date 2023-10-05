From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Thu, 05 Oct 2023 03:06:20 +0000
Message-ID: <258701.c1747966339@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#issuecomment-1747966339
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully booted:
* `ubootRaspberryPi2`
* `ubootRockPro64`: Initially failed with `Error enabling VMMC supply : -114`, fixed after applying https://patchwork.ozlabs.org/project/uboot/list/?series=364753&state=*
* `ubootRock64v2` (from #191538): ~~works with above patch applied (didn't test without, but it is probably necessary)~~ (edit: I accidentally applied the patch to `ubootRock64` instead of `ubootRock64v2`, but `ubootRock64v2` boots fine anyway).
* `ubootOdroidC2`

Failed:
* `ubootRaspberryPi4_64bit`: can't debug right now, but fails to boot
* `ubootOdroidXU3`: not tested, but known bugs have not been fixed, see: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1668654983
