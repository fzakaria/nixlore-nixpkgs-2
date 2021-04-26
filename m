From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Mon, 26 Apr 2021 07:14:23 +0000
Message-ID: <120341.rc620029044@nixpkgs.nixlore.dev>
In-Reply-To: <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev> <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#discussion_r620029044
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
> @@ -1,47 +1,50 @@
> -{ lib, stdenv, requireFile, makeDesktopItem, libicns, imagemagick, jre, fetchzip }:
> -
> +{ lib, stdenv, makeDesktopItem, icoutils, fdupes, imagemagick, jdk11, fetchzip }:
> +# TODO: JDK16 causes STM32CubeMX to crash right now, so we fixed the version to JDK11
> +# This may be fixed in a future version of STM32CubeMX. If you're updating this derivation,

Maybe add a link to the upstream issue
