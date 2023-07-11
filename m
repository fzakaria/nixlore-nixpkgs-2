From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_zen: 6.4.1-zen1 -> 6.4.2-zen1; linuxKernel.kernels.linux_lqx: 6.3.11-lqx2 -> 6.4.2-lqx1; linuxKernel.kernels.linux_{lqx,zen}: add custom extra config
Date: Tue, 11 Jul 2023 00:57:51 +0000
Message-ID: <242722.c1629936543@nixpkgs.nixlore.dev>
In-Reply-To: <242722@nixpkgs.nixlore.dev>
References: <242722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242722#issuecomment-1629936543
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ci failure
```
       >   MODPOST Module.symvers
       > ERROR: modpost: "sched_numa_hop_mask" [drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.ko] undefined!
       > make[1]: *** [/nix/store/dxnj6i9bhi1rfy99vnsic6sjr3yb2s7x-linux-6.4.2-dev/lib/modules/6.4.2-lqx1/source/scripts/Makefile.modpost:136: Module.symvers] Error 1
       > make: *** [/nix/store/dxnj6i9bhi1rfy99vnsic6sjr3yb2s7x-linux-6.4.2-dev/lib/modules/6.4.2-lqx1/source/Makefile:1976: modpost] Error 2
       For full logs, run 'nix log /nix/store/pd3p6jd10q110700vf5qk5xki77ck0cc-linux-6.4.2.drv'.
```
