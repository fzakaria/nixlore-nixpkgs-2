From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-paranoid: init at 0.2
Date: Sun, 16 Jan 2022 23:12:17 +0000
Message-ID: <155215.rc785539007@nixpkgs.nixlore.dev>
In-Reply-To: <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
References: <155215@nixpkgs.nixlore.dev> <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155215#discussion_r785539007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [
> +    flask
> +  ];
> +
> +  pythonImportsCheck = [ "flask_paranoid" ];
> +
> +  # PyPi version does not include test directory
> +  doCheck = false;

Can we fetch from GitHub and execute tests? They tag releases https://github.com/miguelgrinberg/flask-paranoid/tree/v0.2.
