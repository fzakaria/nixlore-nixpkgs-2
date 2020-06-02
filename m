From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: use wrapQtAppsHook
Date: Tue, 02 Jun 2020 13:16:37 +0000
Message-ID: <89345.rc433866012@nixpkgs.nixlore.dev>
In-Reply-To: <89345.patch.654d1ca4b9f6@nixpkgs.nixlore.dev>
References: <89345@nixpkgs.nixlore.dev> <89345.patch.654d1ca4b9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89345#discussion_r433866012
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchFromGitHub, pkgconfig, which, qmake, mkDerivation,
> -  qtbase, qtmultimedia, frei0r, opencolorio, ffmpeg-full,
> -  CoreFoundation  }:
> +{ stdenv, fetchFromGitHub, pkgconfig, which, qmake, mkDerivation, qtbase,
> +  qtmultimedia, wrapQtAppsHook, frei0r, opencolorio, ffmpeg-full,

Do you need both qtbase & qtmultimedia? They're not explicitly used.

Otherwise, diff LGTM. Building locally currently.
