From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Mon, 25 Sep 2023 19:55:21 +0000
Message-ID: <256009.rc1336328616@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1336328616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-SXHGoBD3fxR+zb7JWT8tkYfD+2Nliw9ewI9Me+I4dCU=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

This is missing a pythonImportsCheck and is not running the tests https://github.com/MoshiBin/ssdpy/tree/master/tests
