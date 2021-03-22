From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Mon, 22 Mar 2021 01:30:40 +0000
Message-ID: <115011.rc598375899@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r598375899
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "alexherbo2";
> +    rev = "ef0cb20f9c5e0cddd93fc47fc1857200958815c4";
> +    sha256 = "1k6jzls8vnjrz0225bxl3hj0amdc4qmjr4mklqs2087fr56fvzcx";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://github.com/mawww/kakoune/raw/master/doc/kakoune_logo.svg";
> +    sha256 = "1x9gdrnrqgzvr1ixr6s8ff6cvz01yp2xdh5ad6nbh6p2d094h617";

then add `name = "kakoune.svg";'
