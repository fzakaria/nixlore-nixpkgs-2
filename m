From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_maim:_5.6.3_=E2=86=92_5.7.4?=
Date: Sun, 20 Jun 2021 15:44:32 +0000
Message-ID: <127416.rc654953546@nixpkgs.nixlore.dev>
In-Reply-To: <127416.patch.910c060de8b5@nixpkgs.nixlore.dev>
References: <127416@nixpkgs.nixlore.dev> <127416.patch.910c060de8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127416#discussion_r654953546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/maim/default.nix b/pkgs/tools/graphics/maim/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +    sha256 = "sha256-uFtiwaM3H09vfvz3wVvumbqkoZhLNJxONkMqqqrJBs4=";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs =
> -    [ zlib libpng libjpeg libGLU libGL glm
> +    [ zlib libpng libjpeg libwebp libGLU libGL glm
>        libX11 libXext libXfixes libXrandr libXcomposite slop icu ];

```suggestion
    buildInputs = [ zlib libpng libjpeg libwebp libGLU libGL glm
      libX11 libXext libXfixes libXrandr libXcomposite slop icu ];
```
