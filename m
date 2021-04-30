From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88xxau-aircrack: fc0194 -> c0ce81
Date: Fri, 30 Apr 2021 04:06:44 +0000
Message-ID: <121229.c829790141@nixpkgs.nixlore.dev>
In-Reply-To: <121229@nixpkgs.nixlore.dev>
References: <121229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121229#issuecomment-829790141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121229` at b55e7b78 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl88xxau-aircrack
- linuxPackages_hardkernel_4_14.rtl88xxau-aircrack
- linuxPackages_hardkernel_latest.rtl88xxau-aircrack
- linuxPackages_latest-libre.rtl88xxau-aircrack

  13 packages built successfully:

- linuxPackages.rtl88xxau-aircrack (linuxPackages_5_10.rtl88xxau-aircrack)
- linuxPackages_4_14.rtl88xxau-aircrack
- linuxPackages_4_19.rtl88xxau-aircrack
- linuxPackages_4_4.rtl88xxau-aircrack
- linuxPackages_4_9.rtl88xxau-aircrack
- linuxPackages_5_11.rtl88xxau-aircrack (linuxPackages_latest.rtl88xxau-aircrack)
- linuxPackages_5_4.rtl88xxau-aircrack
- linuxPackages_hardened.rtl88xxau-aircrack
- linuxPackages_latest_hardened.rtl88xxau-aircrack
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_testing_bcachefs.rtl88xxau-aircrack
- linuxPackages_xanmod.rtl88xxau-aircrack
- linuxPackages_zen.rtl88xxau-aircrack

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
