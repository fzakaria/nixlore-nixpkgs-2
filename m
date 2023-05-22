From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 18:04:36 +0000
Message-ID: <217428.rc1200860766@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200860766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/emscripten/overlay.nix b/pkgs/stdenv/emscripten/overlay.nix
> @@ -0,0 +1,38 @@
> [...]
> +    bzip2 = bzip2;
> +    giflib = giflib;
> +    harfbuzz = harfbuzz;
> +    icu = icu;
> +    libjpeg = libjpeg;
> +    libmodplug = libmodplug;
> +    libpng = libpng;
> +    mpg123 = mpg123;

```suggestion
    inherit bullet bzip2 giflib harfbuzz icu libjpeg libmodplug libpng mpg123 zlib;
```
