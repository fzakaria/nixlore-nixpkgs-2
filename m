From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 22:37:12 +0000
Message-ID: <202015.rc1034121020@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034121020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -111,13 +118,20 @@ stdenv.mkDerivation rec {
> [...]
>      md4c
> +    dbus
> +    glib
> +    # unixODBC drivers
> +    unixODBCDrivers.psql
> +    unixODBCDrivers.sqlite
> +    unixODBCDrivers.mariadb
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

same here
