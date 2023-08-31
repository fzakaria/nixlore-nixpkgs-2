From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 12:10:03 +0000
Message-ID: <238392.rc1311533090@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1311533090
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, fontconfig
> +, dedicated ? false # dedicated server
> +, gamedir ? "valve"
> +, enableBsp2 ? false # bsp2 support (for quake)
> +, enableGles1 ? false # gles1 renderer (nanogl)
> +, enableGles2 ? false # gles2 renderer (glwes)
> +, enableGl4es ? false # gles2 renderer (gl4es)
> +, enableGl ? true # opengl renderer

Do we really need all these flags? Have you tested all the cases? I distinctly remember having compile errors when trying to enable only what I needed.
