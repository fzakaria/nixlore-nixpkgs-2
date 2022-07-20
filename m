From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Wed, 20 Jul 2022 16:10:41 +0000
Message-ID: <182217.rc925803840@nixpkgs.nixlore.dev>
In-Reply-To: <182217.r1045317447@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev> <182217.r1045317447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r925803840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, pathpy
> +, pathspec
> +, pydantic
> +, protobuf
> +, tqdm
> +, mlflow
> +, azure-identity
> +, ruamel_yaml

```suggestion
, ruamel-yaml
```
you are using an alias.
