From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 15 Aug 2020 15:25:17 +0000
Message-ID: <95412.rc471000563@nixpkgs.nixlore.dev>
In-Reply-To: <95412.r467991711@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.r467991711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471000563
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  configurePhase = ''
> +    cmake . -DGTK3_INCLUDE_GDK=
> +#     cmake -B build -S $pname
> +#     cmake . -B build -DGTK3_INCLUDE_GDK=
> +#     cmake --build build
> +  '';
> +  installPhase = ''

same here.
