From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2021.01 -> 2021.04
Date: Sat, 01 May 2021 21:00:44 +0000
Message-ID: <121429.c830693745@nixpkgs.nixlore.dev>
In-Reply-To: <121429@nixpkgs.nixlore.dev>
References: <121429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121429#issuecomment-830693745
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121429` at 672c66ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odroid-xu3-bootloader

  17 packages built successfully:

- ubootBananaPim64
- ubootNanoPCT4
- ubootOdroidC2
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootQemuAarch64
- ubootROCPCRK3399
- ubootRaspberryPi3_64bit
- ubootRaspberryPi4_64bit
- ubootRock64
- ubootRockPi4
- ubootRockPro64
- ubootSopine
- ubootTools

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/misc/uboot/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `extraConfig`.
Near pkgs/misc/uboot/default.nix:32:5:
```
   |
32 |   , extraConfig ? ""
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/uboot/default.nix:44:7:
```
   |
44 |       ./0001-configs-rpi-allow-for-bigger-kernels.patch
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/uboot/default.nix:102:7:
```
    |
102 |       license = licenses.gpl2;
    |       ^
```
--------

Result of `nixpkgs-review pr 121429` at 672c66ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odroid-xu3-bootloader

  1 package built successfully:

- ubootTools

  4 suggestions:

- warning: unused-argument

Unused argument: `extraConfig`.
Near pkgs/misc/uboot/default.nix:32:5:
```
   |
32 |   , extraConfig ? ""
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/misc/uboot/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/uboot/default.nix:102:7:
```
    |
102 |       license = licenses.gpl2;
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/uboot/default.nix:44:7:
```
   |
44 |       ./0001-configs-rpi-allow-for-bigger-kernels.patch
   |       ^
```
