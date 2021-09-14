From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {darwin.trash,rpm,dash,jwhois}: fix on aarch64-darwin
Date: Tue, 14 Sep 2021 05:29:17 +0000
Message-ID: <137741.c918816846@nixpkgs.nixlore.dev>
In-Reply-To: <137741@nixpkgs.nixlore.dev>
References: <137741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137741#issuecomment-918816846
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137741` at f3ede855 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- clmagma
- python38Packages.mkl-service
- python39Packages.mkl-service

  3 packages failed to build:

- dash <https://gist.github.com/729864e0bbfb16ccb62149cbf5b2f993>
- tests.haskell.writers <https://gist.github.com/07d59a9cf69fdd5cd64c229f4e4f1220>
- wmii_hg <https://gist.github.com/0477baba081e685ea996fb3797501ee3>

  1 package skipped due to time constraints:

- libmodulemd

  33 packages built successfully:

- aliza
- clair
- createrepo_c
- diffoscopeMinimal
- doodle
- dsseries
- dtrx
- epkowa
- epm
- epson-201106w
- flatpak-builder
- gnunet
- gnunet-gtk
- hydra-unstable
- jwhois
- libdnf
- libextractor
- libsolv
- microdnf
- nice-dcv-client
- perl532Packages.RPM2
- perl534Packages.RPM2
- postscript-lexmark
- python38Packages.libmodulemd
- python38Packages.osc
- python38Packages.rpm
- python39Packages.libmodulemd
- python39Packages.osc
- rpm (python39Packages.rpm)
- rpm-ostree
- rpmextract
- taler-exchange
- taler-merchant

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:15:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/jwhois/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:31:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |                               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/jwhois/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137741` at 9d3086d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- clickshare-csc1
- vdrPlugins.xineliboutput

  4 packages failed to build:

- clmagma <https://gist.github.com/0b98c802de9dfd638b54844a1cebaf80>
- mkl <https://gist.github.com/f7a4d977a72a175f88fde412b9d36a80>
- python38Packages.mkl-service <https://gist.github.com/f7550922a261d5fc2145b765222df182>
- python39Packages.mkl-service <https://gist.github.com/f0b89d9d8b59e6815320e76226052feb>

  2 packages skipped due to time constraints:

- lattice-diamond
- libmodulemd

  59 packages built successfully:

- aliza
- bluejeans-gui
- clair
- createrepo_c
- dash
- dell-530cdn
- diffoscope
- diffoscopeMinimal
- doodle
- drawio
- dsseries
- dtrx
- ec2-utils
- epkowa
- epm
- epson-201106w
- epson-workforce-635-nx625-series
- epson_201207w
- flatpak-builder
- gnunet
- gnunet-gtk
- gutenprintBin
- hpmyroom
- hqplayer-desktop
- hqplayerd
- hydra-unstable
- intel-ocl
- jwhois
- libdnf
- libextractor
- libsolv
- lutris
- lutris-free
- megacli
- microdnf
- micromamba
- mupen64plus
- nice-dcv-client
- perl532Packages.RPM2
- perl534Packages.RPM2
- postscript-lexmark
- python38Packages.libmodulemd
- python38Packages.osc
- python38Packages.rpm
- python39Packages.libmodulemd
- python39Packages.osc
- rpm (python39Packages.rpm)
- realvnc-vnc-viewer
- rpm-ostree
- rpmextract
- scaleft
- snowsql
- taler-exchange
- taler-merchant
- tests.haskell.writers
- vk-messenger
- wmii_hg
- wxmupen64plus
- yandex-disk

  6 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/jwhois/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:15:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/shells/dash/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/shells/dash/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd3 gpl2 ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:31:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |                               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/jwhois/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
