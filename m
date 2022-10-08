From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 16:21:15 +0000
Message-ID: <194937.rc990660277@nixpkgs.nixlore.dev>
In-Reply-To: <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990660277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -167,22 +164,33 @@ in stdenv.mkDerivation rec {
> [...]
>  
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>    ];
>  
> +  # [ 57%] Generating LightThemeAsCeeCode.h...
> +  # ../../utils/image-compiler: error while loading shared libraries:
> +  # lib-theme.so: cannot open shared object file: No such file or directory

Is this fixed at runtime or is it not relevant there?
