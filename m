From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-admonish: init at 1.6.0
Date: Mon, 06 Jun 2022 14:03:24 +0000
Message-ID: <176166.rc890182588@nixpkgs.nixlore.dev>
In-Reply-To: <176166.rc889492809@nixpkgs.nixlore.dev>
References: <176166@nixpkgs.nixlore.dev> <176166.rc889492809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176166#discussion_r890182588
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-admonish/default.nix b/pkgs/tools/text/mdbook-admonish/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-v0usxkGWs/qzUPU6ZwtTpUD7hXdSBZGYQifMZnr7sfI=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  meta = with lib; {
> +    description = "A preprocessor for mdbook to add Material Design admonishments.";

Fixed.
