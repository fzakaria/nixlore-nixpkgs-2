From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.27.0 -> 0.31.0
Date: Fri, 29 Sep 2023 15:24:23 +0000
Message-ID: <258051.rc1341502994@nixpkgs.nixlore.dev>
In-Reply-To: <258051@nixpkgs.nixlore.dev>
References: <258051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258051#discussion_r1341502994
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libinput
> +    glib
> +    gtk3
> +    gnome-desktop
> +    # For keybindings settings schemas
> +    gnome.mutter
> +    wayland
> +  ];

These package dependencies are entirely copied from phoc's list of dependencies (as a placeholder).

TODO use gmobile's actual dependencies.
