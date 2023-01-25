From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Wed, 25 Jan 2023 17:00:53 +0000
Message-ID: <201835.rc1086911070@nixpkgs.nixlore.dev>
In-Reply-To: <201835.patch.0c3c47ab7a8a@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev> <201835.patch.0c3c47ab7a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#discussion_r1086911070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
> @@ -1,16 +1,29 @@
>  { stdenv, lib, rel, addonDir, buildKodiBinaryAddon, fetchFromGitHub, expat, glib, nspr, nss, gtest }:
> +let
> +  bento4 = fetchFromGitHub {

Why not use our https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/video/bento4/default.nix ?
