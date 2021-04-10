From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sat, 10 Apr 2021 19:42:32 +0000
Message-ID: <119058.rc611085335@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r611085335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
> @@ -0,0 +1,120 @@
> +{ lib, stdenv, rustPlatform, rustc, cargo, fetchFromGitHub, pkg-config, cmake, extra-cmake-modules, llvmPackages, bash
> +, withWayland ? true
> +, withIndicator ? true, dbus ? null, dbus_libs ? null, libdbusmenu ? null
> +, withXim ? true, xorg ? null, xlibs ? null, cairo ? null
> +, withGtk2 ? true, gtk2 ? null
> +, withGtk3 ? true, gtk3 ? null
> +, withQt5 ? true, qt5 ? null

```suggestion
, withIndicator ? true, dbus, dbus_libs, libdbusmenu
, withXim ? true, xorg, xlibs, cairo
, withGtk2 ? true, gtk2
, withGtk3 ? true, gtk3
, withQt5 ? true, qt5
```
