From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Sun, 23 Jan 2022 21:18:12 +0000
Message-ID: <152936.rc790332264@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc785526857@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc785526857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r790332264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,73 @@
> +{ pname, version, src, branchDesc, branchName
> +, lib, stdenv, config, fetchFromGitHub
> +, catch2, cmake, ninja, pkg-config, wrapQtAppsHook
> +, boost173, ffmpeg, libusb1, qtbase, qtdeclarative, qtmultimedia, qttools, rapidjson, SDL2

```suggestion
, boost17x, ffmpeg, libusb1, qtbase, qtdeclarative, qtmultimedia, qttools, rapidjson, SDL2
```
then It would be nice to not track a specific boost version so that we can remove older ones eventually.
