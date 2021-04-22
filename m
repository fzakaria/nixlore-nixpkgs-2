From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbip: fix listing functionality
Date: Thu, 22 Apr 2021 21:43:47 +0000
Message-ID: <120267.c825204783@nixpkgs.nixlore.dev>
In-Reply-To: <120267@nixpkgs.nixlore.dev>
References: <120267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120267#issuecomment-825204783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120267` at 9cfbb855 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_4_4.usbip
- linuxPackages_4_9.usbip

  12 packages built successfully:

- linuxPackages-libre.usbip
- linuxPackages.usbip (linuxPackages_5_10.usbip ,linuxPackages_hardened.usbip ,linuxPackages_xen_dom0.usbip ,linuxPackages_xen_dom0_hardened.usbip)
- linuxPackages_4_14.usbip
- linuxPackages_4_19.usbip
- linuxPackages_5_11.usbip (linuxPackages_latest.usbip ,linuxPackages_latest_hardened.usbip ,linuxPackages_latest_xen_dom0.usbip ,linuxPackages_latest_xen_dom0_hardened.usbip)
- linuxPackages_5_4.usbip
- linuxPackages_hardkernel_4_14.usbip (linuxPackages_hardkernel_latest.usbip)
- linuxPackages_latest-libre.usbip
- linuxPackages_lqx.usbip
- linuxPackages_testing_bcachefs.usbip
- linuxPackages_xanmod.usbip
- linuxPackages_zen.usbip

--------

Result of `nixpkgs-review pr 120267` at 9cfbb855 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_4_4.usbip
- linuxPackages_4_9.usbip

  12 packages built successfully:

- linuxPackages-libre.usbip
- linuxPackages.usbip (linuxPackages_5_10.usbip ,linuxPackages_hardened.usbip ,linuxPackages_xen_dom0.usbip ,linuxPackages_xen_dom0_hardened.usbip)
- linuxPackages_4_14.usbip
- linuxPackages_4_19.usbip
- linuxPackages_5_11.usbip (linuxPackages_latest.usbip ,linuxPackages_latest_hardened.usbip ,linuxPackages_latest_xen_dom0.usbip ,linuxPackages_latest_xen_dom0_hardened.usbip)
- linuxPackages_5_4.usbip
- linuxPackages_hardkernel_4_14.usbip (linuxPackages_hardkernel_latest.usbip)
- linuxPackages_latest-libre.usbip
- linuxPackages_lqx.usbip
- linuxPackages_testing_bcachefs.usbip
- linuxPackages_xanmod.usbip
- linuxPackages_zen.usbip

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/usbip/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/usbip/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
