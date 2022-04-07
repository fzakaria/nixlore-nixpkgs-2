From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.gnome-nettool:_3.8.1_=E2=86=92_42.0?=
Date: Thu, 07 Apr 2022 16:18:15 +0000
Message-ID: <167725.rc845338460@nixpkgs.nixlore.dev>
In-Reply-To: <167725.rc845268359@nixpkgs.nixlore.dev>
References: <167725@nixpkgs.nixlore.dev> <167725.rc845268359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167725#discussion_r845338460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
> @@ -1,36 +1,71 @@
> [...]
> -    gtk3 wrapGAppsHook libgtop intltool itstool libxml2
> -    gnome.adwaita-icon-theme
> +    glib
> +    gtk3
> +    libgtop
>    ];
>  
> -  propagatedUserEnvPkgs = [ nmap inetutils ];

I can still see the 6 commands in inetutils.
