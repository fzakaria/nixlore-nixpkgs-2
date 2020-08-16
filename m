From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sun, 16 Aug 2020 18:19:44 +0000
Message-ID: <95412.rc471142770@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471142770
X-GitHub-Login: jtojnar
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

https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/issues/331
