From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/networking: replace name with pname&version
Date: Sun, 01 Aug 2021 21:25:35 +0000
Message-ID: <132350.c890589419@nixpkgs.nixlore.dev>
In-Reply-To: <132350@nixpkgs.nixlore.dev>
References: <132350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132350#issuecomment-890589419
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132350` at f95d9678 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- imapproxy
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  39 packages built successfully:

- ahcpd
- aircrack-ng
- arpoison
- cadaver
- carddav-util
- cksfv
- curl_unix_socket
- dhcpdump
- dnstop
- dropbear
- email
- filegive
- finger_bsd
- flvstreamer
- fping
- freeradius
- get_iplayer
- gftp
- hyenae
- iftop
- imapsync
- jnettop
- jwhois
- lbdb
- maildrop
- miniupnpd
- mpack
- msmtp
- nbd
- ndisc6
- netcat-gnu
- netkittftp
- nssmdns
- ntp
- smokeping
- wifite2
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- zs-apc-spdu-ctl
- zs-wait4host

  36 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/cksfv/default.nix:12:3:
```
   |
12 |   meta = with lib; {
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
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnsmtp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'encode.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macos.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'md5c.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'codes.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:15:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/bsd-finger/default.nix:16:15:
```
   |
16 |   patches = [ ./ubuntu-0.17-9.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/cksfv/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnfile.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'decode.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnapp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macpcstr.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macninit.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macmpack.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/netcat/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/jwhois/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/carddav-util/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macntcp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/flvstreamer/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/carddav-util/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macfile.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/mpack/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'magic.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/jwhois/default.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/flvstreamer/default.nix:12:3:
```
   |
12 |   buildPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macndlog.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'getopt.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/nss-mdns/default.nix:50:5:
```
   |
50 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/ahcpd/default.nix:17:3:
```
   |
17 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/fping/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macbhex.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'part.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/bsd-finger/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnte.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
--------

Result of `nixpkgs-review pr 132350` at f95d9678 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- imapproxy

  49 packages built successfully:

- ahcpd
- aircrack-ng
- arpoison
- cadaver
- carddav-util
- cksfv
- curl_unix_socket
- dhcpdump
- dnstop
- dropbear
- email
- filegive
- finger_bsd
- flvstreamer
- fping
- freeradius
- get_iplayer
- gftp
- hyenae
- iftop
- imapsync
- jnettop
- jwhois
- lbdb
- libvmi
- lsh
- maildrop
- miniupnpd
- mpack
- msmtp
- nbd
- ndisc6
- netboot
- netcat-gnu
- netkittftp
- nssmdns
- ntp
- playonlinux
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- smokeping
- wifite2
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- zs-apc-spdu-ctl
- zs-wait4host

  66 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/dhcpdump/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/mpack/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macntcp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/aircrack-ng/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/fping/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/dhcpdump/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/arpoison/default.nix:26:5:
```
   |
26 |     license = with licenses; [ gpl2 ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnapp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/jwhois/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/lsh/default.nix:13:15:
```
   |
13 |   patches = [ ./pam-service-name.patch ./lshd-no-root-login.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/flvstreamer/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/bsd-finger/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/maildrop/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnte.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macndlog.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/email/default.nix:35:3:
```
   |
35 |   meta = {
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/jnettop/default.nix:25:3:
```
   |
25 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/cadaver/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/lsh/default.nix:50:5:
```
   |
50 |     maintainers = [ ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'codes.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/flvstreamer/default.nix:12:3:
```
   |
12 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/nbd/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jnettop/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/cksfv/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'getopt.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/ahcpd/default.nix:17:3:
```
   |
17 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/miniupnpd/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'magic.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/hyenae/default.nix:20:5:
```
   |
20 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/dnstop/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/carddav-util/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/aircrack-ng/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/maildrop/default.nix:15:15:
```
   |
15 |   patches = [ ./maildrop.configure.hack.patch ]; # for building in chroot
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/cadaver/default.nix:32:5:
```
   |
32 |     license     = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/mpack/default.nix:12:33:
```
   |
12 |   patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ];
   |                                 ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'decode.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/arpoison/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/gftp/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macfile.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/ndisc6/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/mpack/default.nix:12:15:
```
   |
12 |   patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ];
   |               ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macbhex.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/imapsync/default.nix:12:3:
```
   |
12 |   patchPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macninit.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/netcat/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

gnum4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/lsh/default.nix:36:3:
```
   |
36 |   buildInputs = [ gperf guile gmp zlib liboop readline gnum4 pam ];
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'encode.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/jwhois/default.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/cksfv/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macmpack.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/email/default.nix:37:5:
```
   |
37 |     license = with lib.licenses; [ gpl2 ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnsmtp.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macnfile.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jwhois/default.nix:17:15:
```
   |
17 |   patches = [ ./connect.patch ./service-name.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/maildrop/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/lsh/default.nix:13:40:
```
   |
13 |   patches = [ ./pam-service-name.patch ./lshd-no-root-login.patch ];
   |                                        ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/bsd-finger/default.nix:16:15:
```
   |
16 |   patches = [ ./ubuntu-0.17-9.patch ];
   |               ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macpcstr.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/nss-mdns/default.nix:50:5:
```
   |
50 |     maintainers = [ ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/netboot/default.nix:12:3:
```
   |
12 |   buildInputs = [ bison lzo db4 ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/jnettop/default.nix:16:5:
```
   |
16 |     ./no-dns-resolution.patch
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/netboot/default.nix:4:3:
```
  |
4 |   name = "netboot";
  |   ^
```
Near pkgs/tools/networking/netboot/default.nix:5:3:
```
  |
5 |   version = "0.10.2";
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/iftop/default.nix:34:5:
```
   |
34 |     maintainers = [ ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/tmp' doesn't match anything in file 'macos.c'
Near pkgs/tools/networking/mpack/default.nix:32:0:
```
   |
32 |     description = "Utilities for encoding and decoding binary files in MIME";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/carddav-util/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
