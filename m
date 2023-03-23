From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 12:41:30 +0000
Message-ID: <222710.rc1146130216@nixpkgs.nixlore.dev>
In-Reply-To: <222710.rc1146095794@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.rc1146095794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146130216
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,34 +1,68 @@
> -{ lib, stdenv, fetchFromGitHub
> -, pkg-config, which, qmake, wrapQtAppsHook
> -, qtmultimedia, frei0r, opencolorio_1, ffmpeg-full, CoreFoundation }:
> +{
> +  lib,
> +  stdenv,

I just formatted it with alejandra and didn't think about it much.
