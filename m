From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Wed, 12 Jul 2023 17:53:39 +0000
Message-ID: <242534.rc1261536337@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1259655273@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1259655273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1261536337
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    cups
> +    dbus
> +    expat
> +    fontconfig
> +    freetype
> +    gdk-pixbuf
> +    glib
> +    gnome2.GConf

Removing `gnome2.GConf`, the binary seems to still work fine, I'm not sure why the previous maintainer put it, but I didn't look for it.

It is deprecated that's why it will be removed in the near future, right ?
