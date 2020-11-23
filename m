From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init cog at 0.6.0
Date: Mon, 23 Nov 2020 23:37:02 +0000
Message-ID: <96140.rc529065998@nixpkgs.nixlore.dev>
In-Reply-To: <96140.patch.8f027e6b6578@nixpkgs.nixlore.dev>
References: <96140@nixpkgs.nixlore.dev> <96140.patch.8f027e6b6578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96140#discussion_r529065998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/default.nix b/pkgs/development/libraries/libwpe/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "https://wpewebkit.org/releases/${pname}-${version}.tar.xz";
> +    sha256 = "0h6kh8wy2b370y705pl2vp6vp18dkdsgdxh0243ji2v51kxbg157";
> +  };
> +
> +  buildInputs = [ libxkbcommon libGL libX11 ];
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja ];

Please list nativeBuildInputs first.
