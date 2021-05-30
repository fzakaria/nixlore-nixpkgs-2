From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:23:43 +0000
Message-ID: <123287.rc642105070@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642105070
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  src = srcs.arcan;
> +
> +  postUnpack = ''
> +    # ln -sv ${luajit.src} $sourceRoot/external/git/luajit
> +    ln -sv ${freetype.src} $sourceRoot/external/git/freetype
> +    ln -sv ${srcs.openal} $sourceRoot/external/git/openal
> +    ln -sv ${libuvc.src} $sourceRoot/external/git/libuvc

Copy the files instead of linking them.
