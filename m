From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Sun, 07 Aug 2022 20:57:47 +0000
Message-ID: <183086.rc939721479@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r939721479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pypi/default.nix b/pkgs/development/python-modules/pytest-pypi/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # Doesn't include any tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pytest_pypi" ];
> +
> +  meta = with lib; {
> +    description = "Easily test your HTTP library against a local copy of pypi";
> +    homepage = "https://github.com/pypa/pipenv/tests/pytest-pypi";

```suggestion
    homepage = "https://github.com/pypa/pipenv";
```
