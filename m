From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Tue, 11 Jul 2023 12:21:52 +0000
Message-ID: <242534.rc1259655273@nixpkgs.nixlore.dev>
In-Reply-To: <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1259655273
X-GitHub-Login: jtojnar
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

How did you find this? We want to remove GConf.
