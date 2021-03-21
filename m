From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sun, 21 Mar 2021 14:28:17 +0000
Message-ID: <117081.c803591725@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-803591725
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like geocode-glib is incompatible with the new version of libsoup
```
Project name: geocode-glib
Project version: 3.26.2
C compiler for the host machine: gcc (gcc 10.2.0 "gcc (GCC) 10.2.0")
C linker for the host machine: gcc ld.bfd 2.35.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Configuring config.h using configuration
meson.build:29: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
Program glib-mkenums found: YES (/nix/store/a9j3wfymvw7bd2wygg9qz7m4xriican5-glib-2.68.0-dev/bin/glib-mkenums)
Found pkg-config: /nix/store/i7sfbrfn7y5dhgd2k19ys0gv2scz64a1-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency gio-2.0 found: YES 2.68.0
Run-time dependency json-glib-1.0 found: YES 1.6.2
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libsoup-2.4 found: NO (tried pkgconfig)

geocode-glib/meson.build:36:0: ERROR: Dependency "libsoup-2.4" not found, tried pkgconfig
```
