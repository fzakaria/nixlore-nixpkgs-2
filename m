From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-vm-tools: 11.2.5 -> 11.3.0
Date: Wed, 14 Jul 2021 00:14:32 +0000
Message-ID: <129978.rc669191691@nixpkgs.nixlore.dev>
In-Reply-To: <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
References: <129978@nixpkgs.nixlore.dev> <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129978#discussion_r669191691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -1,51 +1,35 @@
> -{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook, fetchpatch,
> -  fuse, libmspack, openssl, pam, xercesc, icu, libdnet, procps, libtirpc, rpcsvc-proto,
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook,
> +  bash, fuse, libmspack, openssl, pam, xercesc, icu, libdnet, procps, libtirpc, rpcsvc-proto,
>    libX11, libXext, libXinerama, libXi, libXrender, libXrandr, libXtst,
>    pkg-config, glib, gdk-pixbuf-xlib, gtk3, gtkmm3, iproute2, dbus, systemd, which,
> +  libdrm, udev,
>    withX ? true }:

```suggestion
{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook
, bash, fuse, libmspack, openssl, pam, xercesc, icu, libdnet, procps, libtirpc, rpcsvc-proto
, libX11, libXext, libXinerama, libXi, libXrender, libXrandr, libXtst
, pkg-config, glib, gdk-pixbuf-xlib, gtk3, gtkmm3, iproute2, dbus, systemd, which
, libdrm, udev
, withX ? true
}:
```
