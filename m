From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.caqti: init at 1.3.0
Date: Sun, 24 Jan 2021 13:31:59 +0000
Message-ID: <110657.rc563293304@nixpkgs.nixlore.dev>
In-Reply-To: <110657.patch.9539e7908bad@nixpkgs.nixlore.dev>
References: <110657@nixpkgs.nixlore.dev> <110657.patch.9539e7908bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110657#discussion_r563293304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0fd96qqwkwjhv6pawk4wivwncszkif0sq05f0g5gd28jzwrsvpqr";
> +  };
> +
> +  buildInputs = [ postgresql ];
> +
> +  meta = {
> +    description = "Bindings to the PostgreSQL library";
> +    license = "LGPL-2.1-or-later WITH OCaml-LGPL-linking-exception";

Many OCaml derivations in `nixpkgs` just use `lib.licenses.lgpl21Plus` and do not worry about the linking exception.
