From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Thu, 11 Aug 2022 07:03:00 +0000
Message-ID: <185767.rc943156473@nixpkgs.nixlore.dev>
In-Reply-To: <185767.rc942698041@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.rc942698041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r943156473
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-8x2oTnFWDx+57OKamci78WRPh+dVBj6SKJALlOBHuSg=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];

done
