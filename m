From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river-luatile: init at v0.1.1
Date: Sat, 25 Mar 2023 15:35:30 +0000
Message-ID: <222509.rc1148391925@nixpkgs.nixlore.dev>
In-Reply-To: <222509.patch.532a2b35ed43@nixpkgs.nixlore.dev>
References: <222509@nixpkgs.nixlore.dev> <222509.patch.532a2b35ed43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222509#discussion_r1148391925
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/river-luatile/default.nix b/pkgs/applications/misc/river-luatile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-A8vx8jN4XUUI970ZsWLKBCd5lO9p3w63b9EiGwk/rCU=";
> +  };
> +
> +  cargoSha256 = "sha256-udfsd1iONlDSQ/7mzzRNNhoJHmXJsxWdhqeKK/onx+4=";
> +
> +  buildInputs = [ luajit ];
> +  nativeBuildInputs = [ pkg-config ];
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";

Why is this needed?
