From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:03:33 +0000
Message-ID: <215001.rc1178475618@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178475618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +let
> +
> +  # To regenerate:
> +  # git clone https://github.com/enthought/sat-solver
> +  # cd sat-solver
> +  # nix-shell -p python3 python3Packages.setuptools --run "python3 ./setup.py build"
> +  # cat simplesat/_version.py

```suggestion
```

This needs to be automated or we just mock it a bit to make our lives easier
