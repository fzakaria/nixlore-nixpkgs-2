From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Wed, 05 Oct 2022 20:56:21 +0000
Message-ID: <194417.rc988346418@nixpkgs.nixlore.dev>
In-Reply-To: <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev> <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#discussion_r988346418
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, stdenv
> +, fetchFromGitLab
> +, makeWrapper
> +, ocamlPackages
> +}:
> +
> +with ocamlPackages;
> +

I think it would be [better](https://nix.dev/anti-patterns/language#with-attrset-expression) to reduce the scope of this.
```suggestion
```
