From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sun, 16 Aug 2020 18:07:51 +0000
Message-ID: <95412.rc471141598@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471000563@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471000563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471141598
X-GitHub-Login: jtojnar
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

See also https://github.com/jtojnar/nixpkgs-hammering/blob/680780f5e01996cda775d38a9991243268808b38/explanations/explicit-phases.md
