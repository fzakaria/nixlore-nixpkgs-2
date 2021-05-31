From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: 4.3.0 -> 4.4.0
Date: Mon, 31 May 2021 17:43:54 +0000
Message-ID: <125108.c851613939@nixpkgs.nixlore.dev>
In-Reply-To: <125108@nixpkgs.nixlore.dev>
References: <125108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125108#issuecomment-851613939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125108` at 6582b652 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/audio/quodlibet/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchurl, python3, wrapGAppsHook, gettext, libsoup, gnome, gtk3, gdk-pixbuf, librsvg,
  |        ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'strict=True' doesn't match anything in file 'tests/test_po.py'
Near pkgs/applications/audio/quodlibet/default.nix:68:0:
```
   |
68 |     description = "GTK-based audio player written in Python, using the Mutagen tagging library";
   | ^
```
--------

Result of `nixpkgs-review pr 125108` at 6582b652 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/audio/quodlibet/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchurl, python3, wrapGAppsHook, gettext, libsoup, gnome, gtk3, gdk-pixbuf, librsvg,
  |        ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'strict=True' doesn't match anything in file 'tests/test_po.py'
Near pkgs/applications/audio/quodlibet/default.nix:68:0:
```
   |
68 |     description = "GTK-based audio player written in Python, using the Mutagen tagging library";
   | ^
```
