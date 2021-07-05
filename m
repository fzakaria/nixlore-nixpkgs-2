From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{altgraph,pyinstaller-hooks-contrib,macholib,PyInstaller,keyboard}: init at {0.17,2021.2,1.14,4.3,0.13.5}
Date: Mon, 05 Jul 2021 18:15:10 +0000
Message-ID: <129344.rc664079031@nixpkgs.nixlore.dev>
In-Reply-To: <129344.patch.55e9455e167a@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev> <129344.patch.55e9455e167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344#discussion_r664079031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "pyinstaller-hooks-contrib";
> +  version = "2021.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-f10GibMNowkhSfxTaoNalARayMnw5t+yOsFxiQ9eqPI=";
> +  };
> +

pythonImportsCheck and checkPhase?
