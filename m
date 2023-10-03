From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Tue, 03 Oct 2023 13:17:54 +0000
Message-ID: <258301.rc1344092722@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1344092722
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libpng
> +    libslirp
> +    libxkbfile
> +    libXrandr
> +    ncurses
> +    SDL2
> +    SDL2_net
> +    SDL_sound

I think this one is vendored & doesn't need to be pulled in here:
- Exists here: https://github.com/joncampbell123/dosbox-x/blob/a641673b16099d0ba0fedb64da311c12a0b1aced/src/libs/decoders/SDL_sound.c
- Pulled into the build here: https://github.com/joncampbell123/dosbox-x/blob/a641673b16099d0ba0fedb64da311c12a0b1aced/src/libs/decoders/Makefile.am#L14-L16

```suggestion
```
