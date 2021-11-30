From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: init at 8.0.0
Date: Tue, 30 Nov 2021 23:07:42 +0000
Message-ID: <146940.rc759730326@nixpkgs.nixlore.dev>
In-Reply-To: <146940.rc759589903@nixpkgs.nixlore.dev>
References: <146940@nixpkgs.nixlore.dev> <146940.rc759589903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146940#discussion_r759730326
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    nss
> +    systemd
> +  ];
> +
> +  unpackPhase = ''
> +    mkdir -p $TMP/${pname} $out/bin
> +    cp $src $TMP/${pname}.deb
> +    ar vx $TMP/${pname}.deb

would you like me to substitute all of them with `tetrio-desktop`?
