From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 29 Oct 2022 01:27:57 +0000
Message-ID: <177578.rc1008603040@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525665@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1008603040
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> -    libGLU
> -    zlib
> +    udev
>      yasm
> +    zlib
>    ];
>  
> -  patches = [ ./pkg_config_additions.patch ./dont_clobber_environment.patch ];

I'm just leaving this removed for now.  If in the future it is proven to be needed, we can re-add it with explanatory comments.
