From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 05 Sep 2020 21:03:36 +0000
Message-ID: <95412.rc483989746@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc483937020@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc483937020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r483989746
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appmenu-gtk-module/default.nix b/pkgs/development/libraries/appmenu-gtk-module/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "vala-panel-project";
> +    repo = "vala-panel-appmenu";
> +    rev = "$version";
> +    sha256 = "sha256:0j6jm34gp1slxvqhwk3r9zngrf73w4vp5s7jv0bj5xh0ns49x81d";
> +  };
> +#  sourceRoot = "source/subprojects/appmenu-gtk-module";
> +  nativeBuildInputs = [ meson cmake pkg-config systemd gtk-doc docbook-xsl-nons ninja ];
> +  buildInputs = [ glib gtk2 gtk3 ];

@LouisDK1 I think you need to make a `appmenu-gtk3-module` and a `appmenu-gtk2-module` to avoid the above issue mentioned. This is done with a lot of other packages
