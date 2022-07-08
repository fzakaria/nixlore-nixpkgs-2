From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Fri, 08 Jul 2022 02:10:47 +0000
Message-ID: <179851.rc916407059@nixpkgs.nixlore.dev>
In-Reply-To: <179851.rc916393849@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev> <179851.rc916393849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#discussion_r916407059
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/media-downloader/default.nix b/pkgs/applications/video/media-downloader/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, qt5
> +, ffmpeg-full
> +, aria2
> +, yt-dlp

All description was copy from upstream, you can check the link see the detail.
