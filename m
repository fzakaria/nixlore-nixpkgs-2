From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_maim:_5.6.3_=E2=86=92_5.7.4?=
Date: Sun, 20 Jun 2021 15:44:53 +0000
Message-ID: <127416.rc654953594@nixpkgs.nixlore.dev>
In-Reply-To: <127416.patch.910c060de8b5@nixpkgs.nixlore.dev>
References: <127416@nixpkgs.nixlore.dev> <127416.patch.910c060de8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127416#discussion_r654953594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/maim/default.nix b/pkgs/tools/graphics/maim/default.nix
> @@ -1,22 +1,21 @@
> [...]
> -    sha256 = "181mjjrjb9fs1ficcv9miqbk94v95j1yli7fjp2dj514g7nj9l3x";
> +    sha256 = "sha256-uFtiwaM3H09vfvz3wVvumbqkoZhLNJxONkMqqqrJBs4=";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs =
> -    [ zlib libpng libjpeg libGLU libGL glm
> +    buildInputs = [ zlib libpng libjpeg libwebp libGLU libGL glm

```suggestion
  buildInputs = [ zlib libpng libjpeg libwebp libGLU libGL glm
```
