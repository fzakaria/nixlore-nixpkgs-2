From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Fri, 27 Jan 2023 07:07:37 +0000
Message-ID: <212306.rc1088642499@nixpkgs.nixlore.dev>
In-Reply-To: <212306.rc1085672125@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev> <212306.rc1085672125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#discussion_r1088642499
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -25,7 +25,7 @@
>  , numactl
>  , writeText
>    # Processing, video codecs, containers
> -, ffmpeg-full
> +, ffmpeg_4

If v1.6.1 by default uses ffmpeg5, so should we.
