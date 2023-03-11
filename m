From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 16:24:11 +0000
Message-ID: <220664.rc1133115895@nixpkgs.nixlore.dev>
In-Reply-To: <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133115895
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sparrow3d/sparrow3d.pc.in b/pkgs/development/libraries/sparrow3d/sparrow3d.pc.in
> @@ -0,0 +1,17 @@
> [...]
> +  sdl \
> +  SDL_image \
> +  SDL_ttf \
> +  SDL_mixer \
> +  SDL_net
> +Cflags: -isystem${includedir}
> +Libs: -L${libdir} -lsparrow3d -lsparrowNet -lsparrowSound
> +

```suggestion
```
