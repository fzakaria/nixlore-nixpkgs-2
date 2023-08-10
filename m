From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Thu, 10 Aug 2023 12:08:52 +0000
Message-ID: <248326.rc1290026318@nixpkgs.nixlore.dev>
In-Reply-To: <248326.rc1289995356@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.rc1289995356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1290026318
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +        install: true
> +    )
> +
> +    install_headers('frozen.h')
> +  '';
> +
> +  preConfigure = ''
> +    cp $mesonBuildFile meson.build

Thanks for the hint, I had to use ${./meson.build}.
