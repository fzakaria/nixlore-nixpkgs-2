From: "jpagex" <jpagex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-test-rs: init at 2.0
Date: Wed, 08 Dec 2021 16:31:25 +0000
Message-ID: <149586.rc765028680@nixpkgs.nixlore.dev>
In-Reply-To: <149586.rc765019904@nixpkgs.nixlore.dev>
References: <149586@nixpkgs.nixlore.dev> <149586.rc765019904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149586#discussion_r765028680
X-GitHub-Login: jpagex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mpizenberg/elm-test-rs/archive/v${version}.tar.gz";
> +    sha256 = "sha256:1manr42w613r9vyji7pxx5gb08jcgkdxv29qqylrqlwxa8d5dcid";
> +  };
> +
> +  buildInputs = [ curl openssl ] ++ lib.optionals stdenv.isDarwin [ Security darwin.apple_sdk.frameworks.CoreServices ];

It is the first time I contribute to Nixpkgs, and I do not know very well what it is the best way to build locally. Maybe you have good pointers for that?
