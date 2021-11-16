From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Tue, 16 Nov 2021 22:06:30 +0000
Message-ID: <146295.rc750699922@nixpkgs.nixlore.dev>
In-Reply-To: <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev> <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#discussion_r750699922
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -539,17 +459,13 @@ in with lib.licenses;
> [...]
> -      sha256 = "0qc66mvraffx6ws972skx3wgblich17q6z42798qn13q1a264p4j";
> -    };
> +    src = getCoreSrc core;
>      description = "Port of MAME to libretro";
>      license = gpl2Plus;
>  
> -    extraBuildInputs = [ alsa-lib libGLU libGL portaudio python27 xorg.libX11 ];
> +    extraBuildInputs = [ alsa-lib libGLU libGL portaudio python3 xorg.libX11 ];

**👏 praise:** :medal_military:  :medal_military:  :medal_military:
