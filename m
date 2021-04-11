From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pycairo: init at 1.18.2
Date: Sun, 11 Apr 2021 21:00:39 +0000
Message-ID: <119185.rc611245467@nixpkgs.nixlore.dev>
In-Reply-To: <119185.patch.7f0e7c858611@nixpkgs.nixlore.dev>
References: <119185@nixpkgs.nixlore.dev> <119185.patch.7f0e7c858611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119185#discussion_r611245467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/1.18.nix b/pkgs/development/python-modules/pycairo/1.18.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  mesonFlags = [
> +    "-Dpython=${if isPy3k then "python3" else "python"}"

```suggestion
    "-Dpython=${python.interpreter}"
```
