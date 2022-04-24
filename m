From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Sun, 24 Apr 2022 13:34:08 +0000
Message-ID: <169600.rc857127444@nixpkgs.nixlore.dev>
In-Reply-To: <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r857127444
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/falkon.nix b/pkgs/applications/kde/falkon.nix
> @@ -1,21 +1,13 @@
>  { stdenv, mkDerivation, lib, fetchFromGitHub, fetchpatch
> -, cmake, extra-cmake-modules, pkg-config, qmake
> +, cmake, extra-cmake-modules, pkg-config
>  , libpthreadstubs, libxcb, libXdmcp
>  , qtsvg, qttools, qtwebengine, qtx11extras
>  , qtwayland, wrapQtAppsHook
> -, kwallet
> +, kwallet, kpurpose, karchive, kio, pyside2, shiboken2

I'm unable to build with pyside2 and shiboken2 in here.
