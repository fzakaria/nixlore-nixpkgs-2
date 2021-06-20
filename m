From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.27 -> 4.0.31
Date: Sun, 20 Jun 2021 01:09:55 +0000
Message-ID: <127503.c864483747@nixpkgs.nixlore.dev>
In-Reply-To: <127503@nixpkgs.nixlore.dev>
References: <127503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127503#issuecomment-864483747
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127503` at 51a7c582 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- bootiso
- unetbootin
- wimlib
- woeusb

  6 packages built successfully:

- fwanalyzer
- fwup
- gnome.gnome-boxes
- memtest86-efi
- mtools
- multibootusb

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

Result of `nixpkgs-review pr 127503` at 51a7c582 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
