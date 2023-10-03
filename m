From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mysqldb: init at 2.0.0
Date: Tue, 03 Oct 2023 02:07:00 +0000
Message-ID: <258288.rc1343364470@nixpkgs.nixlore.dev>
In-Reply-To: <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
References: <258288@nixpkgs.nixlore.dev> <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258288#discussion_r1343364470
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mysqldb/default.nix b/pkgs/development/python-modules/flask-mysqldb/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, flask
> +, mysqlclient
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-mysqldb";
> +  version = "1.0.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
FYI: A new parameter, pyproject, has recently been introduced.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
