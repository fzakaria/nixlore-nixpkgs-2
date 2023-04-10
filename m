From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: init at 2.28.0-unstable-2023-04-09
Date: Mon, 10 Apr 2023 05:51:17 +0000
Message-ID: <225391.rc1161453868@nixpkgs.nixlore.dev>
In-Reply-To: <225391.rc1161283823@nixpkgs.nixlore.dev>
References: <225391@nixpkgs.nixlore.dev> <225391.rc1161283823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225391#discussion_r1161453868
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -0,0 +1,67 @@
> +{ stdenv, lib, fetchFromGitHub, runCommand, unzip, meson, ninja, pkg-config, qtbase, qttools, wrapQtAppsHook, luajit }:
> +let
> +  dataVersion = "2.27.0";
> +  frontendVersion = "unstable-2023-04-09";
> +in
> +stdenv.mkDerivation {
> +  pname = "path-of-building";
> +  version = "${dataVersion}-${frontendVersion}";

I mostly want frontend updates to be visible in the version number, because they affect things more than they possibly should.
