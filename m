From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Mon, 26 Sep 2022 09:01:34 +0000
Message-ID: <170874.rc979748792@nixpkgs.nixlore.dev>
In-Reply-To: <170874.patch.3b4ec09e78e7@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev> <170874.patch.3b4ec09e78e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#discussion_r979748792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "-DAUX_DATA=${overgrowth-data}"
> +    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
> +    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
> +  ];
> +  hardeningDisable = [ "format" ];
> +
> +  installPhase = ''
> +    install -D Overgrowth.bin.* $out/bin/overgrowth

Missing pre and post hooks.
