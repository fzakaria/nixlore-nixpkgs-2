From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki: 1.1.3 -> 1.2.1
Date: Sat, 11 Jul 2020 08:42:57 +0000
Message-ID: <92897.rc453173041@nixpkgs.nixlore.dev>
In-Reply-To: <92897.patch.97da56664c86@nixpkgs.nixlore.dev>
References: <92897@nixpkgs.nixlore.dev> <92897.patch.97da56664c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92897#discussion_r453173041
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
> @@ -1,25 +1,26 @@
> [...]
>    nativeBuildInputs = [
>      cmake pkgconfig protobuf python3Packages.python python3Packages.protobuf
>    ];
> -  buildInputs = [ ffmpeg_3 libopus qtbase qtmultimedia qtsvg protobuf SDL2 ];
> +  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ];
>  
>    doCheck = true;
> +  enableParallelBuilding = true;

```suggestion
```

This is enabled by default when using `cmake`.
