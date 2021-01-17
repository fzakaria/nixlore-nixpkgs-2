From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.awa: init at 0.0.1
Date: Sun, 17 Jan 2021 23:25:07 +0000
Message-ID: <109520.rc559255156@nixpkgs.nixlore.dev>
In-Reply-To: <109520.rc559239242@nixpkgs.nixlore.dev>
References: <109520@nixpkgs.nixlore.dev> <109520.rc559239242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109520#discussion_r559255156
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ ppx_sexp_conv ppx_cstruct ];
> +
> +  propagatedBuildInputs = [
> +    mirage-crypto mirage-crypto-rng mirage-crypto-pk x509
> +    cstruct cstruct-unix cstruct-sexp sexplib rresult mtime
> +    logs fmt cmdliner base64 hacl_x25519 zarith

Good catch, `fmt` can also be moved to `checkInputs`.
