From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sun, 28 Feb 2021 18:33:26 +0000
Message-ID: <114031.rc584338791@nixpkgs.nixlore.dev>
In-Reply-To: <114031.patch.a410e5dc477f@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev> <114031.patch.a410e5dc477f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#discussion_r584338791
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,65 +1,65 @@
> [...]
>      "-I${xorgproto}/include/X11"
>      "-I${libX11.dev}/include/X11"
>      "-I${libXcursor.dev}/include/X11"
>      "-I${SDL2}/include/SDL2"
> -  ];
> -
> -  patches = [
> -    ./rootdir_env.patch

You should probably also remove this file from the repository if the patch isn't necessary anymore.
