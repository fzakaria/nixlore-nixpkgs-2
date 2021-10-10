From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Sun, 10 Oct 2021 16:12:12 +0000
Message-ID: <140627.rc725662053@nixpkgs.nixlore.dev>
In-Reply-To: <140627.r775687524@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.r775687524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r725662053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qstylizer/default.nix b/pkgs/development/python-modules/qstylizer/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  checkInputs = [
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python package designed to help with the construction of PyQt/PySide stylesheets";

```suggestion
    description = "Designed to help with the construction of PyQt/PySide stylesheets";
```
