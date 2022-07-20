From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Wed, 20 Jul 2022 16:09:41 +0000
Message-ID: <182217.rc925802843@nixpkgs.nixlore.dev>
In-Reply-To: <182217.r1045317447@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev> <182217.r1045317447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r925802843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "tests/unit/test_execute.py"
> +    "tests/unit/test_launch.py"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/databrickslabs/dbx";
> +    description = "CLI tool for advanced Databricks jobs management";
> +    license = lib.licenses.databricks-dbx;

```suggestion
    license = licenses.databricks-dbx;
```
