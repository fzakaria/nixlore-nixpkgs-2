From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qremotecontrol-server: 2.4.1 -> unstable-2014-11-05, use Qt5
Date: Wed, 06 Jul 2022 22:41:38 +0000
Message-ID: <177662.rc915310186@nixpkgs.nixlore.dev>
In-Reply-To: <177662.rc902004675@nixpkgs.nixlore.dev>
References: <177662@nixpkgs.nixlore.dev> <177662.rc902004675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177662#discussion_r915310186
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
> @@ -1,21 +1,35 @@
> [...]
> +, qmake
> +, wrapQtAppsHook
> +, qtbase
>  , xorg
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {

Since #108888
