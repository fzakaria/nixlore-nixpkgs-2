From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 19 Jan 2022 01:24:55 +0000
Message-ID: <152936.rc787278481@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc785526857@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc785526857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r787278481
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,73 @@
> +{ pname, version, src, branchDesc, branchName
> +, lib, stdenv, config, fetchFromGitHub
> +, catch2, cmake, ninja, pkg-config, wrapQtAppsHook
> +, boost173, ffmpeg, libusb1, qtbase, qtdeclarative, qtmultimedia, qttools, rapidjson, SDL2

boost17x seems to build fine.
