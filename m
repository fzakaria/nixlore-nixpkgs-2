From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamly2d: init at 2022-08-15.0339
Date: Tue, 20 Dec 2022 14:54:18 +0000
Message-ID: <203614.rc1053406436@nixpkgs.nixlore.dev>
In-Reply-To: <203614.patch.ed09c836d533@nixpkgs.nixlore.dev>
References: <203614@nixpkgs.nixlore.dev> <203614.patch.ed09c836d533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203614#discussion_r1053406436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/seamly2d/default.nix b/pkgs/applications/graphics/seamly2d/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    gcc
> +    xvfb-run
> +    fontconfig
> +    freetype
> +    xorg.libXi
> +    xorg.libXrender
> +    xorg.libxcb
> +    ccache

Also native and probably not useful for nix. I would suggest to remove it.
