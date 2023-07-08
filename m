From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Sat, 08 Jul 2023 02:38:09 +0000
Message-ID: <240974.rc1256777565@nixpkgs.nixlore.dev>
In-Reply-To: <240974.patch.49e2fb7aaefe@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev> <240974.patch.49e2fb7aaefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#discussion_r1256777565
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -1,18 +1,29 @@
> -{ lib, stdenv, buildNpmPackage, fetchFromGitHub, copyDesktopItems
> -, python3, pipewire, libpulseaudio, xdg-utils, electron_24, makeDesktopItem }:
> +{ lib
> +, stdenv

`, stdenv` isn't used please remove
