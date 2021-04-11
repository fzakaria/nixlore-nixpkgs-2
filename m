From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: init at 1.1.1
Date: Sun, 11 Apr 2021 07:54:52 +0000
Message-ID: <119102.c817266191@nixpkgs.nixlore.dev>
In-Reply-To: <119102@nixpkgs.nixlore.dev>
References: <119102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119102#issuecomment-817266191
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119102` at 456ff0ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kooha

  3 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/video/kooha/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, appstream-glib, desktop-file-utils, glib
  |   ^
```
- warning: unused-argument

Unused argument: `python3Packages`.
Near pkgs/applications/video/kooha/default.nix:3:47:
```
  |
3 | , librsvg, meson, ninja, pkg-config, python3, python3Packages, wrapGAppsHook }:
  |                                               ^
```
- warning: unused-argument

Unused argument: `gsettings-desktop-schemas`.
Near pkgs/applications/video/kooha/default.nix:2:26:
```
  |
2 | , gobject-introspection, gsettings-desktop-schemas, gst_all_1, gtk3, libhandy
  |                          ^
```
--------

Result of `nixpkgs-review pr 119102` at 456ff0ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kooha

  3 suggestions:

- warning: unused-argument

Unused argument: `gsettings-desktop-schemas`.
Near pkgs/applications/video/kooha/default.nix:2:26:
```
  |
2 | , gobject-introspection, gsettings-desktop-schemas, gst_all_1, gtk3, libhandy
  |                          ^
```
- warning: unused-argument

Unused argument: `python3Packages`.
Near pkgs/applications/video/kooha/default.nix:3:47:
```
  |
3 | , librsvg, meson, ninja, pkg-config, python3, python3Packages, wrapGAppsHook }:
  |                                               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/video/kooha/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, appstream-glib, desktop-file-utils, glib
  |   ^
```
