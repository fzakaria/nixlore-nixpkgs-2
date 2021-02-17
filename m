From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sha: init at 1.13
Date: Wed, 17 Feb 2021 12:14:39 +0000
Message-ID: <113221.rc577562377@nixpkgs.nixlore.dev>
In-Reply-To: <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
References: <113221@nixpkgs.nixlore.dev> <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113221#discussion_r577562377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  doCheck = true;
> +  checkInputs = [ ounit ];
> +
> +  meta = with lib; {
> +    description = "Binding for SHA interface code in OCaml";
> +    maintainers = [ arthurteisseire ];

Otherwise evaluation fails:

```suggestion
    maintainers = [ maintainers.arthurteisseire ];
```
