From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 23:49:47 +0000
Message-ID: <208013.rc1057980065@nixpkgs.nixlore.dev>
In-Reply-To: <208013.rc1057939089@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev> <208013.rc1057939089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#discussion_r1057980065
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -52,15 +52,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    cmakeFlags = [
> -      "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
> -    ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
> -      ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
> +  cmakeFlags = [
> +    "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
> +  ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"

Ok let's see how this goes :crossed_fingers:
