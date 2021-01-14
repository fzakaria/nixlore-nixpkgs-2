From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Thu, 14 Jan 2021 20:12:26 +0000
Message-ID: <109235.rc557670346@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc557609183@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc557609183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r557670346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -52,6 +54,7 @@ stdenv.mkDerivation rec {
>      fluidsynth wayland wayland-protocols
>    ] ++ optional (!stdenv.hostPlatform.isAarch64) live555
>      ++ optionals withQt5    [ qtbase qtsvg qtx11extras ]
> +    ++ optionals skins2Support (with xorg; [ libXpm freetype libXext libXinerama ])

GitHub didn't show this anymore so I didn't see the discussion.

not using xorg requires an inherit so this is fine.
