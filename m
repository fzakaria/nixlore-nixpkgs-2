From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openapi-spec-validator: add missing dependency on openapi-schema-validator
Date: Tue, 27 Apr 2021 10:10:17 +0000
Message-ID: <120793.rc621066430@nixpkgs.nixlore.dev>
In-Reply-To: <120793.patch.ac9adabaf5ad@nixpkgs.nixlore.dev>
References: <120793@nixpkgs.nixlore.dev> <120793.patch.ac9adabaf5ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120793#discussion_r621066430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-schema-validator/default.nix b/pkgs/development/python-modules/openapi-schema-validator/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit pname version;
> +    sha256 = "a4b2712020284cee880b4c55faa513fbc2f8f07f365deda6098f8ab943c9f0df";
> +  };
> +
> +  propagatedBuildInputs = [ isodate jsonschema six strict-rfc3339 rfc3339-validator ];
> +
> +  checkInputs = [ pytestCheckHook pytestcov pytest-flake8 ];
> +

Missing pythonImportsCheck.
