From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Tue, 27 Jul 2021 08:22:32 +0000
Message-ID: <130359.rc677229335@nixpkgs.nixlore.dev>
In-Reply-To: <130359.rc675299269@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.rc675299269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r677229335
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
> @@ -0,0 +1,67 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, zlib, eigen, libGL, doxygen, spglib
> +, mmtf-cpp, glew, python3, libarchive, libmsym, msgpack, qt5, wrapQtAppsHook
> +}:
> +
> +let
> +  pythonWP = python3.withPackages (p: with p; [ openbabel-bindings numpy ]);

You are right. Was introduced when I've searched for the OpenBabel bindings. Has been removed.
