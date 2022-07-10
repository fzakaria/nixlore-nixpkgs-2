From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sun, 10 Jul 2022 20:17:38 +0000
Message-ID: <180798.rc917441943@nixpkgs.nixlore.dev>
In-Reply-To: <180798.rc917417005@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.rc917417005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917441943
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,50 +1,61 @@
> -{ lib, stdenv, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper, nixosTests }:
> +{ callPackage, buildGoModule, fetchFromGitHub, lib, pkg-config, stdenv, ffmpeg, taglib, zlib, ffmpegSupport ? true, makeWrapper, nixosTests }:
>  
>  with lib;

Oops, I misunderstood. Removed the `with lib;` line.
