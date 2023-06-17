From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sat, 17 Jun 2023 18:43:54 +0000
Message-ID: <237183.rc1233108438@nixpkgs.nixlore.dev>
In-Reply-To: <237183.rc1233083200@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev> <237183.rc1233083200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#discussion_r1233108438
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -0,0 +1,57 @@
> +{ copyDesktopItems, fetchurl, jre, lib, makeDesktopItem, makeWrapper, stdenv, steam-run, withSteamRun ? true, writeShellScript }:
> +
> +stdenv.mkDerivation rec {

Thanks for the links! I've reflected this with the bare-bones understanding I've gotten. Hopefully, it follows the convention.
