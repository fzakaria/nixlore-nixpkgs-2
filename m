From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.gymnasium: 0.29.0 -> 0.29.1
Date: Wed, 23 Aug 2023 14:32:29 +0000
Message-ID: <250554.rc1303115046@nixpkgs.nixlore.dev>
In-Reply-To: <250554.rc1302707926@nixpkgs.nixlore.dev>
References: <250554@nixpkgs.nixlore.dev> <250554.rc1302707926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250554#discussion_r1303115046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybox2d/default.nix b/pkgs/development/python-modules/pybox2d/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "Box2D"
> +    "Box2D._Box2D"
> +  ];
> +
> +  # Tests need to start GUI windows.

Maybe, but I can't manage to run tests anyway (even in a non-nix venv) because of some dependency problems.
I think that those tests are not really made to run in a CI/pytest fashion.
