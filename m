From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrlichtmt: init at 1.9.0mt4; minetest: use irrlichtmt, add deprecation warning aliases for _4
Date: Tue, 01 Feb 2022 19:15:51 +0000
Message-ID: <157623.rc796917949@nixpkgs.nixlore.dev>
In-Reply-To: <157623.patch.6aa5e708db5f@nixpkgs.nixlore.dev>
References: <157623@nixpkgs.nixlore.dev> <157623.patch.6aa5e708db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157623#discussion_r796917949
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -35,7 +38,7 @@ let
>        "-DENABLE_FREETYPE=1"
>        "-DENABLE_GETTEXT=1"
>        "-DENABLE_SYSTEM_JSONCPP=1"
> -      "-DIRRLICHT_INCLUDE_DIR=${irrlicht}/include/irrlicht"
> +      "-DIRRLICHT_INCLUDE_DIR=${irrlichtmt}/include/irrlichtmt"

Since Minetest 5.5.0 can be compiled with touch support, can we add an option for that? `ENABLE_TOUCH` is the flag according to the README at https://github.com/minetest/minetest.
