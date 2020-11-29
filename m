From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major updates
Date: Sun, 29 Nov 2020 23:58:53 +0000
Message-ID: <105368.rc532289638@nixpkgs.nixlore.dev>
In-Reply-To: <105368.patch.23e4559e0777@nixpkgs.nixlore.dev>
References: <105368@nixpkgs.nixlore.dev> <105368.patch.23e4559e0777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105368#discussion_r532289638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -29,21 +30,39 @@ buildPythonPackage rec {
> [...]
> +  pytestFlagsArray = [
> +    "--ignore=nbconvert/preprocessors/tests/test_execute.py"
> +    # can't resolve template paths within sandbox
> +    "--ignore=nbconvert/tests/base.py"
> +    "--ignore=nbconvert/tests/test_nbconvertapp.py"
> +  ];
> +
> +

```suggestion

```

Aren't pytestFlagsArray and disabledTests exclusive?
