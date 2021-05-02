From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 02 May 2021 09:40:29 +0000
Message-ID: <119132.rc624664471@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624591427@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624591427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624664471
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  preBuild = ''
> +    # Else, the ex_cldr package will try to download locales at build time
> +    cp -a ${cldrLocales}/* $MIX_DEPS_PATH/ex_cldr/priv/cldr/locales/
> +
> +    # Install the compiled js part
> +    cp -a "${js}/libexec/mobilizon/deps/priv/static" ./priv

The message shows on startup or on accessing a resource first if I remember correctly.
I'm about to have a go at packing another application, I'll post the warning message soon.
