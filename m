From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Tue, 19 Sep 2023 15:20:33 +0000
Message-ID: <245433.rc1330310741@nixpkgs.nixlore.dev>
In-Reply-To: <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1330310741
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -1,79 +1,73 @@
> [...]
> +      "-Wno-dev"
> +      "-DOpenGL_GL_PREFERENCE=${GL}"
>        "-DUSE_DOUBLE_PRECISION=ON"
>        "-DBULLET2_MULTITHREADING=ON"
> +      # linking fails when we try to build without demos
> +      # "-DBUILD_EXTRAS=OFF"
> +      # "-DBUILD_BULLET2_DEMOS=OFF"
> +      # "-DBUILD_OPENGL3_DEMOS=OFF"

Can we just remove these lines?
