From: "HaxSam" <HaxSam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Mon, 08 May 2023 08:19:47 +0000
Message-ID: <230301.rc1187166112@nixpkgs.nixlore.dev>
In-Reply-To: <230301.rc1187138672@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.rc1187138672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1187166112
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -4,12 +4,24 @@
> [...]
>  , mpv
> +, vlc
> +, iina
> +, catt
> +, syncplay
> +, ffmpeg
>  , aria2
> +, player ? "mpv"

I looked it up and saw that they also put the runtime deps in `buildInputs`. I thought you are not supposed to do that?
