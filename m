From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Wed, 22 Jun 2022 09:37:29 +0000
Message-ID: <178312.rc903516419@nixpkgs.nixlore.dev>
In-Reply-To: <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r903516419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscpy/default.nix b/pkgs/development/python-modules/oscpy/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    owner = "kivy";
> +    repo = "oscpy";
> +    rev = "v${version}";
> +    hash = "sha256-Luj36JLgU9xbBMydeobyf98U5zs5VwWQOPGV7TPXQwA=";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +

Missing pythonImportsCheck
