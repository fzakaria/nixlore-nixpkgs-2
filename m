From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Wed, 10 May 2023 10:01:27 +0000
Message-ID: <230545.rc1189671903@nixpkgs.nixlore.dev>
In-Reply-To: <230545.patch.f95647d1f652@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.patch.f95647d1f652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1189671903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtchart/default.nix b/pkgs/development/python-modules/pyqtchart/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "PyQt5.QtChart"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the Qt Charts library";
> +    homepage = "https://riverbankcomputing.com/";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.mesaPlatforms;

```suggestion
```
there is no mesa used here and python is linux + darwin anyway
