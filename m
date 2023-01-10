From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-quality: replace with mpvScripts.quality-menu v3.0.1
Date: Tue, 10 Jan 2023 14:09:32 +0000
Message-ID: <179743.rc1065829334@nixpkgs.nixlore.dev>
In-Reply-To: <179743.rc1065287816@nixpkgs.nixlore.dev>
References: <179743@nixpkgs.nixlore.dev> <179743.rc1065287816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179743#discussion_r1065829334
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28691,12 +28691,13 @@ with pkgs;
> [...]
> +    quality-menu = callPackage ../applications/video/mpv/scripts/quality-menu.nix { };
>      simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
>      sponsorblock = callPackage ../applications/video/mpv/scripts/sponsorblock.nix {};
>      thumbnail = callPackage ../applications/video/mpv/scripts/thumbnail.nix { };
>      vr-reversal = callPackage ../applications/video/mpv/scripts/vr-reversal.nix {};
> -    youtube-quality = callPackage ../applications/video/mpv/scripts/youtube-quality.nix { };
>      cutter = callPackage ../applications/video/mpv/scripts/cutter.nix { };
> +    youtube-quality = throw "youtube-quality is no longer maintained, use quality-menu instead"; # added 2022-12-26

How can I add this to `aliases.nix` without causing `error: Alias mpvScripts is still in all-packages.nix`?
