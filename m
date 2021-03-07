From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Sun, 07 Mar 2021 23:55:53 +0000
Message-ID: <115358.rc589109036@nixpkgs.nixlore.dev>
In-Reply-To: <115358.patch.bf88066aec22@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev> <115358.patch.bf88066aec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#discussion_r589109036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix b/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # pythonPackages
> +, pylint-plugin-utils
> +, flask_sqlalchemy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylint_flask_sqlalchemy";

```suggestion
  pname = "pylint-flask-sqlalchemy";
```
