From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.26 -> 4.0.27
Date: Sat, 17 Apr 2021 10:05:43 +0000
Message-ID: <119693.c821799802@nixpkgs.nixlore.dev>
In-Reply-To: <119693@nixpkgs.nixlore.dev>
References: <119693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119693#issuecomment-821799802
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119693` at 63eda681 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- multibootusb

  9 packages built successfully:

- fwanalyzer
- fwup
- gnome3.gnome-boxes
- ipxe
- memtest86-efi
- mtools
- syslinux
- unetbootin
- wimlib

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/mtools/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/mtools/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119693` at 63eda681 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- multibootusb
- unetbootin
- wimlib

  5 packages built successfully:

- fwanalyzer
- fwup
- gnome3.gnome-boxes
- memtest86-efi
- mtools

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/mtools/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/mtools/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
