From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 08 Jan 2022 12:20:04 +0000
Message-ID: <120479.rc780663911@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc641612354@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc641612354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r780663911
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # manim-latex
> +    standalone everysel preview doublestroke ms setspace rsfs relsize ragged2e
> +    fundus-calligra microtype wasysym physics dvisvgm jknapltx wasy cm-super
> +    babel-english gnu-freefont mathastext cbfonts-fd;
> +  };
> +in
> +buildPythonApplication rec {
> +  pname = "manim-community";

the problem is, we already have a package called `manim` in nixpkgs. unfortunately the existing package is a very outdated version and also not the community developed of manim. Maybe it could be worth considering removing the existing one in favor of manim-community.
