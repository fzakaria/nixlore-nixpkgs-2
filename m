From: "Yorwba" <Yorwba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nvidia=5Fx11:_390.151_=E2=86=92_390.154,_470.12?= =?utf-8?q?9.06_=E2=86=92_470.141.03,_515.57_=E2=86=92_515.65.01?=
Date: Sat, 08 Oct 2022 18:47:17 +0000
Message-ID: <184980.c1272377129@nixpkgs.nixlore.dev>
In-Reply-To: <184980@nixpkgs.nixlore.dev>
References: <184980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1272377129
X-GitHub-Login: Yorwba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported to `release-22.05` like #173859 was? 

The 470.129.06 driver fails to compile on kernel 5.19 (latest in `release-22.05`), complaining about `dma_resv_add_excl_fence` and suggesting `nv_dma_resv_add_excl_fence` instead. That sounds related to the [comment above](https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1203725753) about the `NV_DMA_RESV_ADD_FENCE_PRESENT` conftest.
