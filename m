From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Fri, 25 Aug 2023 20:10:35 +0000
Message-ID: <250349.rc1306110747@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1306110747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -34,20 +42,29 @@ buildPythonPackage rec {
> [...]
> +    pytest-cov
> +    pytest-xdist
> +    pytestCheckHook
>    ];
>  
>    disabledTestPaths = [
>      "tests-cuda"
> +    "tests-cuda-kernels"

A comment would be nice
