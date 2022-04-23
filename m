From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: unstable-2021-09-02 -> unstable-2022-02-18
Date: Sat, 23 Apr 2022 08:54:29 +0000
Message-ID: <169906.rc856869476@nixpkgs.nixlore.dev>
In-Reply-To: <169906.patch.1610bf2db99f@nixpkgs.nixlore.dev>
References: <169906@nixpkgs.nixlore.dev> <169906.patch.1610bf2db99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169906#discussion_r856869476
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
> @@ -1,15 +1,15 @@
> -{ fetchFromGitHub, lib, stdenv, ffmpeg, cmake, libpng, pkg-config, libjpeg
> +{ fetchFromGitHub, fetchpatch, lib, stdenv, ffmpeg, cmake, libpng, pkg-config, libjpeg

`fetchpatch` leftover from testing?

Other than that, lgtm.
