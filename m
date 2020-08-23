From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-hidapi: init at 1.1.1
Date: Sun, 23 Aug 2020 06:46:54 +0000
Message-ID: <96049.rc475179917@nixpkgs.nixlore.dev>
In-Reply-To: <96049.r472985064@nixpkgs.nixlore.dev>
References: <96049@nixpkgs.nixlore.dev> <96049.r472985064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96049#discussion_r475179917
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-hidapi/default.nix b/pkgs/development/ocaml-modules/ocaml-hidapi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "ocaml-hidapi";
> +    rev = version;
> +    sha256 = "1qhc8iby3i54zflbi3yrnhpg62pwdl6g2sfnykgashjy7ghh495y";
> +  };
> +
> +  minimumOCamlVersion = "4.03";
> +
> +  buildInputs = [ bigstring hidapi pkg-config ];

The `bigstring` library should be propagated.
