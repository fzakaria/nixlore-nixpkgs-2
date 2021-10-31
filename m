From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.libretro-snes9x: init at 1.60.0.29
Date: Sun, 31 Oct 2021 20:38:23 +0000
Message-ID: <143891.rc739873284@nixpkgs.nixlore.dev>
In-Reply-To: <143891.patch.fe0e4fd20eb6@nixpkgs.nixlore.dev>
References: <143891@nixpkgs.nixlore.dev> <143891.patch.fe0e4fd20eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143891#discussion_r739873284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/libretro/default.nix b/pkgs/applications/video/kodi-packages/libretro/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, rel, buildKodiBinaryAddon, fetchFromGitHub, tinyxml }:
> +buildKodiBinaryAddon rec {

```suggestion
{ lib, rel, buildKodiBinaryAddon, fetchFromGitHub, tinyxml }:

buildKodiBinaryAddon rec {
```
