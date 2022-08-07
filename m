From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Sun, 07 Aug 2022 20:57:24 +0000
Message-ID: <183086.rc939721415@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r939721415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pypi/default.nix b/pkgs/development/python-modules/pytest-pypi/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "sha256-vxJ6AcBGM2+s97h8fbYHuQ4EesdZdDcrKgGljIuUG2A=";
> +  };
> +
> +  sourceRoot = "source/tests/pytest-pypi";
> +
> +  propagatedBuildInputs = [
> +    flask
> +    pytest

```suggestion
```
pytest is special in that it is never propagated to be easily overwriteable.
