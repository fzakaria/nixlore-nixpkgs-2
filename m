From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandoc: init at 2.4
Date: Sun, 19 Mar 2023 20:01:36 +0000
Message-ID: <222053.rc1141460165@nixpkgs.nixlore.dev>
In-Reply-To: <222053.patch.efaace431d3d@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev> <222053.patch.efaace431d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053#discussion_r1141460165
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-53LCxthxFGiUV5go268e/VOOtk/H5x1KazoRoYuu+Q0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    plumbum
> +    ply
> +  ];
> +

The upstream repo contains something that looks like a [unittest](https://github.com/boisgera/pandoc/blob/master/test.py). It's not possible to execute the tests, add `doCheck = false;` with a comment please.

Please add `pythonImportsCheck`.
