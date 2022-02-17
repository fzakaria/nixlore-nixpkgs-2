From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 6.10.0 -> 6.15.5
Date: Thu, 17 Feb 2022 17:50:28 +0000
Message-ID: <159026.rc809316268@nixpkgs.nixlore.dev>
In-Reply-To: <159026.rc809142502@nixpkgs.nixlore.dev>
References: <159026@nixpkgs.nixlore.dev> <159026.rc809142502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159026#discussion_r809316268
X-GitHub-Login: wd15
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

Disabled now.
