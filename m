From: "kilacoda-old" <kilacoda-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 28 May 2021 14:42:25 +0000
Message-ID: <120479.rc641604837@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r641604837
X-GitHub-Login: kilacoda-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    standalone everysel preview doublestroke ms setspace rsfs relsize ragged2e
> +    fundus-calligra microtype wasysym physics dvisvgm jknapltx wasy cm-super
> +    babel-english gnu-freefont mathastext cbfonts-fd;
> +  };
> +in
> +buildPythonApplication rec {
> +  pname = "manim-community";
> +  version = "0.5.0";

We're currently at v0.6.0, with 0.7.0 releasing in a few weeks. Might be a good idea to change it accordingly.
```suggestion
  version = "0.6.0";
```

Also, for new releases, would this have to be updated manually? Is there any mechanism to use the latest version from PyPI instead?
