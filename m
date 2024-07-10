From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Wed, 10 Jul 2024 06:36:12 +0000
Message-ID: <252218.rc1671696348@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1671696348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9019,6 +9019,10 @@ self: super: with self; {
>  
>    openapi-core = callPackage ../development/python-modules/openapi-core { };
>  
> +  openusd = callPackage ../development/python-modules/openusd {
> +    alembic = pkgs.alembic;

```suggestion
    inherit (pkgs) alembic;
```
