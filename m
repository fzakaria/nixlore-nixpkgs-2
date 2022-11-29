From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Tue, 29 Nov 2022 00:18:34 +0000
Message-ID: <202015.rc1034178529@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1034120622@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1034120622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034178529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -90,7 +98,9 @@ let
>        qt3d = callPackage ./modules/qt3d.nix { };
>        qt5compat = callPackage ./modules/qt5compat.nix { };
>        qtcharts = callPackage ./modules/qtcharts.nix { };
> -      qtconnectivity = callPackage ./modules/qtconnectivity.nix { };
> +      qtconnectivity = callPackage ./modules/qtconnectivity.nix {

It actually uses the same callPackage wrapper as in qtbase.
