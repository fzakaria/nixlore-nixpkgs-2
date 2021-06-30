From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-gnome: init at 20210623
Date: Wed, 30 Jun 2021 00:01:54 +0000
Message-ID: <128278.rc661040054@nixpkgs.nixlore.dev>
In-Reply-To: <128278.rc660811127@nixpkgs.nixlore.dev>
References: <128278@nixpkgs.nixlore.dev> <128278.rc660811127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128278#discussion_r661040054
X-GitHub-Login: VergeDX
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

Explanation comment added : )
