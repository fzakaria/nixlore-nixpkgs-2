From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 05 Feb 2022 09:13:07 +0000
Message-ID: <141883.rc800037970@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc797609145@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc797609145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r800037970
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
> @@ -0,0 +1,39 @@
> +{ mkDerivation
> +, lib
> +, fetchFromGitHub
> +, wrapQtAppsHook
> +, qtbase
> +, qmake
> +, qtx11extras ? null # qt5
> +, qt5compat ? null # qt6

this is for compatibility with 

libsForQt5.callPackage
libsForQt6.callPackage

better solution?
