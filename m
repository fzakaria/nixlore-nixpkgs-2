From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 26 Mar 2022 15:29:06 +0000
Message-ID: <120479.rc835777043@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc787765860@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc787765860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r835777043
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isosurfaces/default.nix b/pkgs/development/python-modules/isosurfaces/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    longDescription = ''
> +      Construct isolines/isosurfaces of a 2D/3D scalar field defined by a
> +      function, i.e. curves over which f(x,y)=0 or surfaces over which
> +      f(x,y,z)=0. Most similar libraries use marching squares or similar over a
> +      uniform grid, but this uses a quadtree to avoid wasting time sampling
> +      many far from the implicit surface.
> +    '';
> +    license = licenses.mit;

c91c98fd02a origin/add-manim-com cloup & isosurfaces: add maintainer
