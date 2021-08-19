From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:39:50 +0000
Message-ID: <134657.rc692175072@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692175072
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rfc7748/default.nix b/pkgs/development/ocaml-modules/rfc7748/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ ounit ];
> +
> +  meta = {
> +    homepage = "https://github.com/burgerdev/ocaml-rfc7748";
> +    description = "Elliptic Curve Diffie-Hellman on Edwards Curves (X25519, X448)";
> +    longDescription = ''
> +        This library implements the ECDH functions 'X25519' and 'X448' as specified

Indentation.
