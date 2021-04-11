From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sun, 11 Apr 2021 13:50:34 +0000
Message-ID: <119058.rc611191815@nixpkgs.nixlore.dev>
In-Reply-To: <119058.rc611085335@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.rc611085335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r611191815
X-GitHub-Login: Riey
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

How can I test build correctly? I tried with `nix-build -A kime` and it succeed but CI was failed
