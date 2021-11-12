From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Fri, 12 Nov 2021 23:43:09 +0000
Message-ID: <145697.r805301020@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#pullrequestreview-805301020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/145697

2 packages marked as broken and skipped:
linuxKernel.packages.hardkernel_4_14.rtl88xxau-aircrack linuxPackages_hardkernel_latest.rtl88xxau-aircrack

1 package failed to build:
linuxPackages_hardened.rtl88xxau-aircrack

18 packages built:
linuxKernel.packages.linux_4_14.rtl88xxau-aircrack linuxPackages_4_14_hardened.rtl88xxau-aircrack linuxKernel.packages.linux_4_19.rtl88xxau-aircrack linuxPackages_4_19_hardened.rtl88xxau-aircrack linuxKernel.packages.linux_4_4.rtl88xxau-aircrack linuxKernel.packages.linux_4_9.rtl88xxau-aircrack linuxPackages.rtl88xxau-aircrack linuxKernel.packages.linux_5_14.rtl88xxau-aircrack linuxPackages_5_14_hardened.rtl88xxau-aircrack linuxPackages_latest.rtl88xxau-aircrack linuxKernel.packages.linux_5_4.rtl88xxau-aircrack linuxPackages_5_4_hardened.rtl88xxau-aircrack linuxPackages_latest-libre.rtl88xxau-aircrack linuxPackages-libre.rtl88xxau-aircrack linuxPackages_lqx.rtl88xxau-aircrack linuxPackages_testing_bcachefs.rtl88xxau-aircrack linuxPackages_xanmod.rtl88xxau-aircrack linuxPackages_zen.rtl88xxau-aircrack
```

cc @SuperSandro2000

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
