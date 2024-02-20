From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.{shiny, rsconnect_*}: init
Date: Tue, 20 Feb 2024 08:26:07 +0000
Message-ID: <231189.rc1495411758@nixpkgs.nixlore.dev>
In-Reply-To: <231189.patch.2165b6acc0c1@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev> <231189.patch.2165b6acc0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189#discussion_r1495411758
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +# Test inputs
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "contextvars";
> +  version = "2.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

A new standard
