From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: 0.4.3 -> 0.4.4
Date: Fri, 22 Sep 2023 03:41:42 +0000
Message-ID: <256611.c1730759309@nixpkgs.nixlore.dev>
In-Reply-To: <256611@nixpkgs.nixlore.dev>
References: <256611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256611#issuecomment-1730759309
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>  1 package failed to build:
>
>
- linuxKernel.packages.linux_lqx.ddcci-driver
>
>

Failure seems unrelated?
```
error: builder for '/nix/store/29pc3jyh5iz7d0v6rfxp7d2xslqk1g1d-linux-config-6.5.4.drv' failed with exit code 255;
       last 10 log lines:
       > GOT: make: Leaving directory '/build/source'
       > warning: unused option: CFS_BANDWIDTH
       > error: unused option: DEFAULT_BBR2
       > error: option not set correctly: DEFAULT_TCP_CONG (wanted 'bbr2', got 'cubic')
       > warning: unused option: MLX5_CORE_EN
       > warning: unused option: PSI
       > warning: unused option: RT_GROUP_SCHED
       > warning: unused option: SCHED_AUTOGROUP
       > warning: unused option: SCHED_CORE
       > error: unused option: TCP_CONG_BBR2
       For full logs, run 'nix log /nix/store/29pc3jyh5iz7d0v6rfxp7d2xslqk1g1d-linux-config-6.5.4.drv'.
error: 1 dependencies of derivation '/nix/store/cvp230mxw77wxjcis98y7b5jn576xgf0-linux-6.5.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/404ixi69nd3i8pwrl3bkbjqhav0kawk6-ddcci-driver-6.5.4-0.4.4.drv' failed to build
```
[`nix log /nix/store/29pc3jyh5iz7d0v6rfxp7d2xslqk1g1d-linux-config-6.5.4.drv`](https://github.com/NixOS/nixpkgs/files/12696505/29pc3jyh5iz7d0v6rfxp7d2xslqk1g1d-linux-config-6.5.4.drv.log)
