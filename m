From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.json-data-encdoing: init at 0.8, ocamlPackages.data-encdoing: init at 0.2.0
Date: Sat, 10 Jul 2021 14:44:08 +0000
Message-ID: <129444.rc667347557@nixpkgs.nixlore.dev>
In-Reply-To: <129444.rc666703477@nixpkgs.nixlore.dev>
References: <129444@nixpkgs.nixlore.dev> <129444.rc666703477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129444#discussion_r667347557
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/json-data-encoding/bson.nix b/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
> @@ -0,0 +1,23 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://gitlab.com/nomadic-labs/json-data-encoding";
> +    description = "Type-safe encoding to and decoding from JSON (bson support)";
> +    license = lib.licenses.lgpl3;
> +    maintainers = [ lib.maintainers.ulrikstrid ];
> +  };

I won't have time before Monday, but it's up to you. If you want me to reuse it I'll do that
