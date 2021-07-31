From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.33 -> 4.0.34
Date: Sat, 31 Jul 2021 12:41:32 +0000
Message-ID: <132211.c890342703@nixpkgs.nixlore.dev>
In-Reply-To: <132211@nixpkgs.nixlore.dev>
References: <132211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132211#issuecomment-890342703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132211` at 7887182e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- bootiso
- unetbootin
- wimlib
- woeusb

  7 packages built successfully:

- fwanalyzer
- fwup
- gnome.gnome-boxes
- ipxe
- memtest86-efi
- mtools
- multibootusb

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
--------

Result of `nixpkgs-review pr 132211` at 7887182e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- bootiso
- fwanalyzer
- fwup
- gnome.gnome-boxes
- ipxe
- memtest86-efi
- mtools
- multibootusb
- syslinux
- unetbootin
- wimlib
- woeusb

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
