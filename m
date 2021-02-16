From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Tue, 16 Feb 2021 06:39:48 +0000
Message-ID: <113093.c779621969@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#issuecomment-779621969
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you set a lower bound? It seems that it does not build with linux < 5.x.

Result of `nixpkgs-review pr 113093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.mbp2018-bridge-drv
- linuxPackages_hardkernel_4_14.mbp2018-bridge-drv
- linuxPackages_hardkernel_latest.mbp2018-bridge-drv
- linuxPackages_latest-libre.mbp2018-bridge-drv

  4 packages failed to build:

- linuxPackages_4_14.mbp2018-bridge-drv
- linuxPackages_4_19.mbp2018-bridge-drv
- linuxPackages_4_4.mbp2018-bridge-drv
- linuxPackages_4_9.mbp2018-bridge-drv

  11 packages built:

- linuxPackages.mbp2018-bridge-drv (linuxPackages_5_4.mbp2018-bridge-drv)
- linuxPackages_5_10.mbp2018-bridge-drv (linuxPackages_latest.mbp2018-bridge-drv)
- linuxPackages_hardened.mbp2018-bridge-drv
- linuxPackages_latest_hardened.mbp2018-bridge-drv
- linuxPackages_latest_xen_dom0.mbp2018-bridge-drv
- linuxPackages_latest_xen_dom0_hardened.mbp2018-bridge-drv
- linuxPackages_lqx.mbp2018-bridge-drv
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv
- linuxPackages_xen_dom0.mbp2018-bridge-drv
- linuxPackages_xen_dom0_hardened.mbp2018-bridge-drv
- linuxPackages_zen.mbp2018-bridge-drv
