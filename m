From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Tue, 24 Jan 2023 17:39:39 +0000
Message-ID: <212306.rc1085672125@nixpkgs.nixlore.dev>
In-Reply-To: <212306.patch.c8bb1b66fd21@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev> <212306.patch.c8bb1b66fd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#discussion_r1085672125
X-GitHub-Login: Tungsten842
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

Why don't you use ffmpeg_5 instead, handbrake [supports it.](https://github.com/flathub/fr.handbrake.ghb/blob/c6ec84ddc2e5e89eb95b0b6c39e011b3af36963d/fr.handbrake.ghb.json#L122)
