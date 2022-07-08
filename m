From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Fri, 08 Jul 2022 01:39:06 +0000
Message-ID: <179851.rc916393849@nixpkgs.nixlore.dev>
In-Reply-To: <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev> <179851.patch.8dcdd419d110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#discussion_r916393849
X-GitHub-Login: AndersonTorres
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

You said in the description it is a frontend for youtube-dl.
And here you are using an specific fork.
Any reason for that?
