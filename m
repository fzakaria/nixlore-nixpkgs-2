From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 6.10.0 -> 6.15.5
Date: Thu, 17 Feb 2022 14:59:29 +0000
Message-ID: <159026.rc809142502@nixpkgs.nixlore.dev>
In-Reply-To: <159026.patch.358ba4ca56e7@nixpkgs.nixlore.dev>
References: <159026@nixpkgs.nixlore.dev> <159026.patch.358ba4ca56e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159026#discussion_r809142502
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
> @@ -29,12 +29,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    pandas
> +    pytestCheckHook
> +    requests-mock
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/test_tes.py"
> +    "tests/test_tibanna.py"

I'm getting some errors on "tests/test_linting.py".  Since it is failing on linting, I think it should be safe disable it too.
