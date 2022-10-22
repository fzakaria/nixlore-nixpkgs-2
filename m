From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 19:46:41 +0000
Message-ID: <177578.rc1002566655@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525665@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002566655
X-GitHub-Login: winterqt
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

> I'm happy to re-add the patch file, I would just want to have an understanding of what it's for before doing so.

Yeah, same -- that's why I mentioned it. I want to make sure we're not breaking something by removing it, though maybe it's just not required anymore for whatever reason.
