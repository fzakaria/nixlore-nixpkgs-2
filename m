From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Mon, 03 May 2021 09:47:20 +0000
Message-ID: <115358.rc624983568@nixpkgs.nixlore.dev>
In-Reply-To: <115358.rc589109152@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev> <115358.rc589109152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#discussion_r624983568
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

Also, I tried cloning the repo and running the tests manually, and I got the same results. So the build tools are not the problem.
