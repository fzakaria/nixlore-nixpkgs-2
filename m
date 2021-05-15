From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sat, 15 May 2021 01:06:58 +0000
Message-ID: <123053.c841576268@nixpkgs.nixlore.dev>
In-Reply-To: <123053@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#issuecomment-841576268
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123053` at a8898703 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.netatop
- linuxPackages_4_4.netatop
- linuxPackages_4_9.netatop
- linuxPackages_hardkernel_4_14.netatop
- linuxPackages_hardkernel_latest.netatop
- linuxPackages_latest-libre.netatop
- linuxPackages_testing_bcachefs.netatop
- linuxPackages_xanmod.netatop

  11 packages built successfully:

- atop
- linuxPackages.netatop (linuxPackages_5_10.netatop)
- linuxPackages_4_14.netatop
- linuxPackages_4_19.netatop
- linuxPackages_5_11.netatop (linuxPackages_latest.netatop)
- linuxPackages_5_12.netatop
- linuxPackages_5_4.netatop
- linuxPackages_hardened.netatop
- linuxPackages_latest_hardened.netatop
- linuxPackages_lqx.netatop
- linuxPackages_zen.netatop

--------

Result of `nixpkgs-review pr 123053` at a8898703 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.netatop
- linuxPackages_hardkernel_4_14.netatop
- linuxPackages_hardkernel_latest.netatop
- linuxPackages_latest-libre.netatop

  15 packages built successfully:

- atop
- linuxPackages.netatop (linuxPackages_5_10.netatop)
- linuxPackages_4_14.netatop
- linuxPackages_4_19.netatop
- linuxPackages_4_4.netatop
- linuxPackages_4_9.netatop
- linuxPackages_5_11.netatop (linuxPackages_latest.netatop)
- linuxPackages_5_12.netatop
- linuxPackages_5_4.netatop
- linuxPackages_hardened.netatop
- linuxPackages_latest_hardened.netatop
- linuxPackages_lqx.netatop
- linuxPackages_testing_bcachefs.netatop
- linuxPackages_xanmod.netatop
- linuxPackages_zen.netatop

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/netatop/default.nix:19:15:
```
   |
19 |   patches = [ ./netatop.service.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/atop/default.nix:41:5:
```
   |
41 |     ./atopacct.service.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/atop/default.nix:38:5:
```
   |
38 |     ./atop-pm.sh.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/atop/default.nix:42:31:
```
   |
42 |   ] ++ (if withAtopgpu then [ ./atopgpu.service.patch ] else [ ]);
   |                               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/netatop/default.nix:42:5:
```
   |
42 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/atop/default.nix:39:5:
```
   |
39 |     ./atop-rotate.service.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/atop/default.nix:40:5:
```
   |
40 |     ./atop.service.patch
   |     ^
```
