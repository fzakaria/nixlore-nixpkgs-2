From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Wed, 10 May 2023 10:03:03 +0000
Message-ID: <230545.rc1189673918@nixpkgs.nixlore.dev>
In-Reply-To: <230545.patch.82070ce6fd7b@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.patch.82070ce6fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1189673918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "PyQt5.Qt3DCore"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the Qt 3D framework";
> +    homepage = "https://riverbankcomputing.com/";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.mesaPlatforms;

```suggestion
```
