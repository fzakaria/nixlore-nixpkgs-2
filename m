From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: 2.1.1 -> 2.2.0-RC2
Date: Sat, 12 Sep 2020 18:26:21 +0000
Message-ID: <97834.rc487435629@nixpkgs.nixlore.dev>
In-Reply-To: <97834.patch.a1a52ab8669a@nixpkgs.nixlore.dev>
References: <97834@nixpkgs.nixlore.dev> <97834.patch.a1a52ab8669a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97834#discussion_r487435629
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -1,9 +1,11 @@
> -{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg_3, jack2,
> -  liblo, libpulseaudio, libsndfile, pkgconfig, python3Packages,
> -  which, withFrontend ? true,
> -  withQt ? true, qtbase ? null, wrapQtAppsHook ? null,
> -  withGtk2 ? true, gtk2 ? null,
> -  withGtk3 ? true, gtk3 ? null }:
> +{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg_3, jack2

```suggestion
{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg, jack2
```
