From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Fri, 31 Dec 2021 15:49:24 +0000
Message-ID: <152312.rc777025876@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r777025876
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "aruiz";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1dp4xrdz2p4vx2gd871vcy0nk6lkai4r3ddiw38ic6a8pq9npn11";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +  buildInputs = [ makeWrapper gdk-pixbuf libwebp ];

Shall we move `makeWrapper` to `nativeBuildInputs`?
