From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-gnome: init at 20210623
Date: Tue, 29 Jun 2021 23:49:15 +0000
Message-ID: <128278.rc661035827@nixpkgs.nixlore.dev>
In-Reply-To: <128278.rc660811127@nixpkgs.nixlore.dev>
References: <128278@nixpkgs.nixlore.dev> <128278.rc660811127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128278#discussion_r661035827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gnome/default.nix b/pkgs/data/themes/flat-remix-gnome/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ glib ];
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  preInstall = ''
> +    # https://github.com/daniruiz/flat-remix-gnome/blob/20210623/Makefile#L50
> +    mkdir -p $out/share/gnome-shell/
> +    touch $out/share/gnome-shell/gnome-shell-theme.gresource

Oh, right. I was reading the wrong branch. An explanation comment might still be useful.
