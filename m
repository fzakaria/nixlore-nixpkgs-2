From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Fri, 03 Jul 2020 10:33:09 +0000
Message-ID: <91504.rc449511883@nixpkgs.nixlore.dev>
In-Reply-To: <91504.rc448428663@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.rc448428663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r449511883
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/evolution-ews/default.nix b/pkgs/desktops/gnome-3/misc/evolution-ews/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  
> +  buildInputs = [
> +    cmake gettext intltool pkgconfig evolution-data-server gnome3.evolution sqlite libgdata
> +    gtk3 webkitgtk
> +  ];
> +  
> +  buildPhase = ''
> +   rm -rf  src/addressbook/e-book-backend-ews.c

fixed.
