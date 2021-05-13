From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openslide: init at 3.4.1
Date: Thu, 13 May 2021 20:21:06 +0000
Message-ID: <122830.rc632080176@nixpkgs.nixlore.dev>
In-Reply-To: <122830.patch.eb88a2fb423b@nixpkgs.nixlore.dev>
References: <122830@nixpkgs.nixlore.dev> <122830.patch.eb88a2fb423b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122830#discussion_r632080176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openslide/default.nix b/pkgs/development/libraries/openslide/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "openslide";
> +    repo = "openslide";
> +    rev = "v${version}";
> +    sha256 = "1g4hhjr4cbx754cwi9wl84k33bkg232w8ajic7aqhzm8x182hszp";
> +  };
> +
> +  buildInputs = [ cairo glib gdk-pixbuf libjpeg libpng libtiff libxml2 openjpeg
> +                  sqlite zlib ];

```suggestion
  buildInputs = [ cairo glib gdk-pixbuf libjpeg libpng libtiff libxml2 openjpeg sqlite zlib ];
```
