From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] play-with-mpv: init at 2020-05-18
Date: Sat, 27 Mar 2021 00:53:24 +0000
Message-ID: <93473.rc602645600@nixpkgs.nixlore.dev>
In-Reply-To: <93473.patch.dadad73c0b49@nixpkgs.nixlore.dev>
References: <93473@nixpkgs.nixlore.dev> <93473.patch.dadad73c0b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93473#discussion_r602645600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/play-with-mpv/default.nix b/pkgs/tools/video/play-with-mpv/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, python3Packages, fetchFromGitHub, fetchurl, youtube-dl, git }:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
let
  install_freedesktop = fetchurl {
    url = "https://github.com/thann/install_freedesktop/tarball/2673e8da4a67bee0ffc52a0ea381a541b4becdd4";
    sha256 = "0j8d5jdcyqbl5p6sc1ags86v3hr2sghmqqi99d1mvc064g90ckrv";
  };
in
python3Packages.buildPythonApplication rec {
```
