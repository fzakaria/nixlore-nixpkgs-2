From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupytext: fix build by adding missing markdown-it-py dep; python3 only
Date: Tue, 08 Dec 2020 18:08:19 +0000
Message-ID: <106311.rc538676866@nixpkgs.nixlore.dev>
In-Reply-To: <106311.patch.b2d64e2c2841@nixpkgs.nixlore.dev>
References: <106311@nixpkgs.nixlore.dev> <106311.patch.b2d64e2c2841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106311#discussion_r538676866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  propagatedBuildInputs = [ attrs ];
> +
> +  checkInputs = [
> +    coverage
> +    pytest-benchmark
> +    psutil
> +    pytest

```suggestion
```
