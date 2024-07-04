From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 09:20:18 +0000
Message-ID: <209941.rc1665410875@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.d27c900cb723@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.d27c900cb723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665410875
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -80,15 +81,19 @@ mkDerivation {
> [...]
>    # https://github.com/NixOS/nixpkgs/issues/83885
> -  patches = [ ./dependency-paths.patch ];
> +  patches = [ ./dependency-paths.patch ./dependency-paths-glaxnimate.patch ];
>  
> -  inherit mediainfo;
> -  ffmpeg = ffmpeg-full;
> -  mlt = mlt-full;
> +  # Needed to replace @glaxnimate@ by its path

This comment does not explain what all the other things are for.
