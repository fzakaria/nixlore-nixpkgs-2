From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pure-splitmix: init at 0.3
Date: Wed, 20 Apr 2022 08:02:24 +0000
Message-ID: <169405.rc853843771@nixpkgs.nixlore.dev>
In-Reply-To: <169405.patch.2cdad12fb77b@nixpkgs.nixlore.dev>
References: <169405@nixpkgs.nixlore.dev> <169405.patch.2cdad12fb77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169405#discussion_r853843771
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pure-splitmix/default.nix b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Lysxia/pure-splitmix";
> +    description = "Purely functional splittable PRNG";
> +    license = license.mit;

```suggestion
    license = licenses.mit;
```
