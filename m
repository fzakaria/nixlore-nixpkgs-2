From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:43:20 +0000
Message-ID: <121648.rc625541382@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625541382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest-datadir
> +, pyyaml
> +, setuptools-scm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-regressions";
> +  version = "2.2.0";

```suggestion
  version = "2.2.0";
  disabled = pythonOlder "3.6";
```
