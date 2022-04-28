From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Thu, 28 Apr 2022 12:15:46 +0000
Message-ID: <170618.rc860818401@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.76fbad7ba64d@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.76fbad7ba64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r860818401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    fontmath
> +    lxml
> +    setuptools
> +  ];
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  meta = {
> +    description = "fontmake compiles fonts from various sources (.glyphs, .ufo, designspace) into binaries (.otf, .ttf).";

```suggestion
    description = "Compiles fonts from various sources (.glyphs, .ufo, designspace) into binaries formats (.otf, .ttf)";
```
