From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Mon, 03 May 2021 09:45:42 +0000
Message-ID: <115358.rc624982894@nixpkgs.nixlore.dev>
In-Reply-To: <115358.rc589109152@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev> <115358.rc589109152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#discussion_r624982894
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix b/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest tests/test_plugin.py
> +  '';
> +
> +  doCheck = false; # Tests don't seem to work

The project seems to be hosted on a private gitlab server, and I don't think I authenticate in order to leave an issue.

[link to the issue page for the repo](https://gitlab.anybox.cloud/rboyer/pylint_flask_sqlalchemy/-/issues)
