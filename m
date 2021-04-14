From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 3.20.2.2 -> 3.20.11.0
Date: Wed, 14 Apr 2021 19:54:52 +0000
Message-ID: <119450.c819791305@nixpkgs.nixlore.dev>
In-Reply-To: <119450@nixpkgs.nixlore.dev>
References: <119450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119450#issuecomment-819791305
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119450` at 8cdcc8f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- appimagekit
- dovecot
- dovecot_fts_xapian
- dovecot_pigeonhole
- gerbera
- inotify-tools
- llpp
- nextcloud-client
- sshlatex
- transmission
- transmission-gtk
- transmission-qt

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/misc/inotify-tools/default.nix:1:49:
```
  |
1 | { lib, stdenv, autoreconfHook, fetchFromGitHub, fetchpatch }:
  |                                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/inotify-tools/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 119450` at 8cdcc8f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- appimagekit
- dovecot
- dovecot_fts_xapian
- dovecot_pigeonhole
- gerbera
- inotify-tools
- llpp
- nextcloud-client
- sshlatex
- transmission
- transmission-gtk
- transmission-qt

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/misc/inotify-tools/default.nix:1:49:
```
  |
1 | { lib, stdenv, autoreconfHook, fetchFromGitHub, fetchpatch }:
  |                                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/inotify-tools/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
