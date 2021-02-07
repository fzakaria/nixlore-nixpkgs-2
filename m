From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clight: 4.1 -> 4.2
Date: Sun, 07 Feb 2021 05:37:13 +0000
Message-ID: <112254.rc571548525@nixpkgs.nixlore.dev>
In-Reply-To: <112254.patch.5662c1e2af77@nixpkgs.nixlore.dev>
References: <112254@nixpkgs.nixlore.dev> <112254.patch.5662c1e2af77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112254#discussion_r571548525
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
> @@ -1,23 +1,31 @@
> -{ lib, stdenv, fetchFromGitHub
> +{ lib, stdenv, fetchFromGitHub, fetchpatch
>  , dbus, cmake, pkg-config
> -, glib, udev, polkit, libmodule
> +, glib, udev, polkit, libusb, libjpeg, libmodule

`libusb` is an alias to `libusb1`.

```suggestion
, glib, udev, polkit, libusb1, libjpeg, libmodule
```
