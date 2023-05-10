From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Wed, 10 May 2023 10:02:33 +0000
Message-ID: <230545.rc1189673407@nixpkgs.nixlore.dev>
In-Reply-To: <230545.r1420262901@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.r1420262901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1189673407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt5-stubs/default.nix b/pkgs/development/python-modules/pyqt5-stubs/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pyqtchart
> +    pyqt3d
> +    pyqtdatavisualization
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mypy

```suggestion
```
we don't run linters in python packages
