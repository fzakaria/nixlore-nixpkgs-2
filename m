From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Sat, 02 Jul 2022 02:46:13 +0000
Message-ID: <179851.rc912310774@nixpkgs.nixlore.dev>
In-Reply-To: <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev> <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#discussion_r912310774
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/media-downloader/default.nix b/pkgs/applications/video/media-downloader/default.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  qt5,

The usual format is
```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, qt5
```
