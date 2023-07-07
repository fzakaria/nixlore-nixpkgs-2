From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.utop: 2.12.1 -> 2.13.0
Date: Fri, 07 Jul 2023 12:42:28 +0000
Message-ID: <242003.rc1255766280@nixpkgs.nixlore.dev>
In-Reply-To: <242003.patch.db1e75513fb3@nixpkgs.nixlore.dev>
References: <242003@nixpkgs.nixlore.dev> <242003.patch.db1e75513fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242003#discussion_r1255766280
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
> @@ -1,19 +1,19 @@
> [...]
>    pname = "utop";
>  
> -  version = "2.12.1";
> -  propagatedBuildInputs = [ findlib lambda-term zed logs ];
> +  version = "2.13.0";
> +  propagatedBuildInputs = [ findlib lambda-term xdg zed logs ];
>  
>    minimalOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.11";
```
