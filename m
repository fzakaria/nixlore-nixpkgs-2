From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Wed, 27 Sep 2023 23:12:46 +0000
Message-ID: <257714.rc1339322894@nixpkgs.nixlore.dev>
In-Reply-To: <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339322894
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "test_postgres_options_config_in_ini"
> +  ];
> +  pythonImportsCheck = [ "pytest_postgresql" ];
> +
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.python.org/pypi/pytest-postgresql";
> +    description = "Pytest plugin that enables you to test your code that relies on a running PostgreSQL Database";

```suggestion
    description = "Pytest plugin to test code on a temporary PostgreSQL Database";
```
