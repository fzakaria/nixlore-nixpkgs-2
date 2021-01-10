From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 19:42:30 +0000
Message-ID: <108274.rc554613250@nixpkgs.nixlore.dev>
In-Reply-To: <108274.rc554598130@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.rc554598130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r554613250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -81,66 +120,76 @@ let
> [...]
> +    rm natives/natives-desktop/libs/libarc*.so
> +    rm backends/backend-sdl/libs/linux64/libsdl-arc*.so
> +
> +    cd ../Mindustry
> +  '' + cleanupMindustrySrc;
> +
> +  buildInputs = [ SDL2 glew alsaLib ];
> +  nativeBuildInputs = [ pkg-config gradle_6 makeWrapper jdk ant copyDesktopItems ];

Done.
