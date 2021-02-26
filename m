From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 0.99.6 -> 0.99.8.1
Date: Fri, 26 Feb 2021 18:29:15 +0000
Message-ID: <114271.rc583835790@nixpkgs.nixlore.dev>
In-Reply-To: <114271.rc582745682@nixpkgs.nixlore.dev>
References: <114271@nixpkgs.nixlore.dev> <114271.rc582745682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114271#discussion_r583835790
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -1,27 +1,27 @@
> -{ lib, stdenv, fetchFromGitLab, fetchFromGitHub, pkg-config, meson, ninja,
> -  git, criterion, wrapGAppsHook, gtk3, libconfig, gnuplot, opencv,
> -  fftwFloat, cfitsio, gsl, exiv2, curl, librtprocess, ffmpeg,
> +{ lib, stdenv, fetchFromGitLab, pkg-config, meson, ninja, wrapGAppsHook,
> +  git, criterion, gtk3, libconfig, gnuplot, opencv, json-glib,

Thanks for the review. I've made the requested change, marking as resolved.
