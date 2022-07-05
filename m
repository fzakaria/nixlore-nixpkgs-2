From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 06:59:45 +0000
Message-ID: <177530.rc913449414@nixpkgs.nixlore.dev>
In-Reply-To: <177530.rc913284291@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.rc913284291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913449414
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qmake2cmake/readme.md b/pkgs/development/python-modules/qmake2cmake/readme.md
> @@ -0,0 +1,21 @@
> [...]
> +## debugging
> +
> +```nix
> +stdenv.mkDerivation {
> +  cmakeFlags = [ "--debug-output" ];
> +  makeFlags = [ "-d" ];
> +  # debug qmake2cmake
> +  QMAKE2CMAKE_DEBUG_DUMP_FILES = "1"; # *.pro CMakeLists.txt (TODO: cmake_install.cmake)

thats just the readme
