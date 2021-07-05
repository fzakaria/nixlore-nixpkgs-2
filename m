From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:17:08 +0000
Message-ID: <128986.rc664142081@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.5065f185f0f9@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.5065f185f0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664142081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pythonAtLeast
> +, flask
> +, pytest
> +, pytest-runner
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Flask-Paranoid";

```suggestion
  pname = "flask-paranoid";
```
