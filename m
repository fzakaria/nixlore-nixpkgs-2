From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 29 Mar 2022 16:58:44 +0000
Message-ID: <120479.rc837704820@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639712@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r837704820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      description = "Mapbox-earcut fast triangulation of 2D-polygons";
> +      longDescription = ''
> +        Python bindings for the C++ implementation of the Mapbox Earcut
> +        library, which provides very fast and quite robust triangulation of 2D
> +        polygons.
> +      '';
> +      maintainers = with maintainers; [ friedelino ];
> +      broken = pybind11.version < "2.6.0"; # broken because of missing submodules in lower versions

ping
