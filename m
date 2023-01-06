From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 06 Jan 2023 23:53:05 +0000
Message-ID: <204198.rc1063889817@nixpkgs.nixlore.dev>
In-Reply-To: <204198.r1239533863@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.r1239533863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1063889817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> +, enableLto ? false # build with link-time optimization
> +/*
> + *  Program options
> + */
> +, ffmpegProgram ? true # Build ffmpeg executable
> +, ffplayProgram ? true # Build ffplay executable
> +, ffprobeProgram ? true # Build ffprobe executable
> +, qtFaststartProgram ? true # Build qt-faststart executable

these options should be more intuitive, like `buildExecutableFfmpeg`. If not now, in a future iteration.
