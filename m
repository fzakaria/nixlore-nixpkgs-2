From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Fri, 23 Jul 2021 04:24:07 +0000
Message-ID: <130359.rc675299269@nixpkgs.nixlore.dev>
In-Reply-To: <130359.patch.43e749aa76d2@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.patch.43e749aa76d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r675299269
X-GitHub-Login: Artturin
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

this doesn't seem to be used anywhere
