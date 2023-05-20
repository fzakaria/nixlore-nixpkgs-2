From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Sat, 20 May 2023 21:46:53 +0000
Message-ID: <230545.rc1199663966@nixpkgs.nixlore.dev>
In-Reply-To: <230545.rc1199647760@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.rc1199647760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1199663966
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "PyQtDataVisualization";
> +  version = "5.15.5";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Thanks for the hint. I should have read the python chapter in the manual before packaging python modules.
