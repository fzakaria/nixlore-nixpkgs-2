From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Mon, 17 Aug 2020 09:15:56 +0000
Message-ID: <95412.rc471348333@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471142770@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471142770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471348333
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    make install
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Port of the Unity GTK Module";
> +    license = licenses.lgpl3Only;

Let's see the outcome of this.
