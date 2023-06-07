From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 0.7.1 -> 0.8.0
Date: Wed, 07 Jun 2023 17:06:29 +0000
Message-ID: <232602.rc1221927157@nixpkgs.nixlore.dev>
In-Reply-To: <232602.patch.c46ddfe23fbf@nixpkgs.nixlore.dev>
References: <232602@nixpkgs.nixlore.dev> <232602.patch.c46ddfe23fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232602#discussion_r1221927157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -16,23 +15,19 @@ let
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-dCPWrB/Jqm4/kS6J/3jcQG291tFKAZSEptEYLGOZsLo=";
> +    sha256 = "sha256-w01QB3mufeKdo4d0BBm6xiidnnyo9CLpmntT6690leM=";

```suggestion
    hash = "sha256-w01QB3mufeKdo4d0BBm6xiidnnyo9CLpmntT6690leM=";
```
