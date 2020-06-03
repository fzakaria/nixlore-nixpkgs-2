From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxappearance: default to Gtk3
Date: Wed, 03 Jun 2020 22:00:55 +0000
Message-ID: <89420.rc434882258@nixpkgs.nixlore.dev>
In-Reply-To: <89420.patch.9644b56c74b7@nixpkgs.nixlore.dev>
References: <89420@nixpkgs.nixlore.dev> <89420.patch.9644b56c74b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89420#discussion_r434882258
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
> @@ -1,26 +1,42 @@
> [...]
> +    description = "Lightweight program for configuring the theme and fonts of gtk applications";
>      homepage = "https://lxde.org/";
> -    maintainers = [ stdenv.lib.maintainers.hinton ];
> -    platforms = stdenv.lib.platforms.linux;
> -    license = stdenv.lib.licenses.gpl2;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with  maintainers; [ hinton romildo ];

Does `nixpkgs-fmt` really insert this double space here?
