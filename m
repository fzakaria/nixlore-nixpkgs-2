From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Nov 2020 01:19:08 +0000
Message-ID: <102151.rc530046574@nixpkgs.nixlore.dev>
In-Reply-To: <102151.patch.4d2fc9ce4052@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.patch.4d2fc9ce4052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r530046574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [ hypothesis pytestpep8 pytest pytestrunner line_profiler ];
> +  buildInputs = [ pytestrunner ];
> +
> +  checkPhase = ''
> +    python setup.py test
> +  '';
> +
> +  pythonImportsCheck = [ "numdifftools" ];

This is not required when running actual tests.
