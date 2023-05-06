From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Sat, 06 May 2023 10:23:54 +0000
Message-ID: <230301.rc1186676488@nixpkgs.nixlore.dev>
In-Reply-To: <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1186676488
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -4,10 +4,18 @@
> [...]
> +, vlc
> +, iina
> +, catt
> +, syncplay
> +, ffmpeg
>  , aria2
> +, player ? "mpv"
> +, chromecast ? "false"

Nix has booleans, so `chromecastSupport ? false` is way better here.
