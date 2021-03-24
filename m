From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Wed, 24 Mar 2021 23:06:18 +0000
Message-ID: <115358.rc600931411@nixpkgs.nixlore.dev>
In-Reply-To: <115358.rc589109152@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev> <115358.rc589109152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#discussion_r600931411
X-GitHub-Login: SuperSandro2000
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

Can you change the commit to reflect that? Something like tests are broken with an upstream link to an issue would be ideal.
