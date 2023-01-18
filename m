From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-benchmark: 3.4.1 -> 4.0.0
Date: Wed, 18 Jan 2023 00:27:45 +0000
Message-ID: <211015.rc1072968317@nixpkgs.nixlore.dev>
In-Reply-To: <211015.patch.c8d6b322fbb5@nixpkgs.nixlore.dev>
References: <211015@nixpkgs.nixlore.dev> <211015.patch.c8d6b322fbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211015#discussion_r1072968317
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
> @@ -10,14 +10,14 @@
> [...]
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "ionelmc";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-qc/8Epax5bPUZvhq42xSj6NUq0T4gbO5dDDS6omWBOU=";
> +    sha256 = "sha256-f9Ty4+5PycraxoLUSa9JFusV5Cot6bBWKfOGHZIRR3o=";

```suggestion
    hash = "sha256-f9Ty4+5PycraxoLUSa9JFusV5Cot6bBWKfOGHZIRR3o=";
```
