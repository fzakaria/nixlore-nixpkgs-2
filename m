From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook-plantuml: init at 0.7.0
Date: Fri, 19 Nov 2021 16:18:12 +0000
Message-ID: <144594.rc753336619@nixpkgs.nixlore.dev>
In-Reply-To: <144594.rc748718965@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev> <144594.rc748718965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594#discussion_r753336619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "1m53sp3k387injn6mwk2c6rkzw16b12m4j7q0p69fdb3fiqbkign";
> +  };
> +
> +  cargoSha256 = "0xi14k86ym3rfz6901lmj444y814m7vp90bwsyjmcph3hdv6mjp0";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl.dev ]

That shouldn't make a big difference, I just want to avoid any compatibility problems and unexcepted things that may arise because we do that nowhere else really.
