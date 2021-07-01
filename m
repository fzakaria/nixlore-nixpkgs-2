From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mip: init at 1.13.0
Date: Thu, 01 Jul 2021 16:20:32 +0000
Message-ID: <128896.rc662429428@nixpkgs.nixlore.dev>
In-Reply-To: <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev> <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896#discussion_r662429428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  buildInputs = [ setuptools_scm cffi ];
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coin-or/python-mip";
> +    description = "MIP is a collection of tools for Mixed-Integer Linear programs.";

```suggestion
    description = "Ccollection of tools for Mixed-Integer Linear programs";
```
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
