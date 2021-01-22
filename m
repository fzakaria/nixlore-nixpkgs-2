From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 15:15:58 +0000
Message-ID: <110433.rc562700833@nixpkgs.nixlore.dev>
In-Reply-To: <110433.rc562510132@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.rc562510132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562700833
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroid/default.nix b/pkgs/games/freedroid/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    SDL SDL_image SDL_gfx
> +    (SDL_mixer.override { enableMusicMod = true; })
> +    libjpeg libpng libvorbis zlib
> +  ];
> +
> +  postPatch = "touch NEWS";
> +
> +  preConfigure = "./autogen.sh";

Yes, we can :-) Thanks!
