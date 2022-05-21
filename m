From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 21 May 2022 15:11:30 +0000
Message-ID: <120479.rc878706060@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.d37086b4bf46@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.d37086b4bf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r878706060
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isosurfaces/default.nix b/pkgs/development/python-modules/isosurfaces/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [
> +    numpy
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jared-hughes/isosurfaces";
> +    description = "Construct isolines/isosurfaces of a 2D/3D scalar field defined by a function. ";

`meta.description` should not end with a period.
```suggestion
    description = "Construct isolines/isosurfaces of a 2D/3D scalar field defined by a function";
```
