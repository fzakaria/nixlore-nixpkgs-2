From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{altgraph,pyinstaller-hooks-contrib,macholib,PyInstaller,keyboard}: init at {0.17,2021.2,1.14,4.3,0.13.5}
Date: Mon, 05 Jul 2021 18:16:40 +0000
Message-ID: <129344.rc664079422@nixpkgs.nixlore.dev>
In-Reply-To: <129344.patch.8df0bd7fd23e@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev> <129344.patch.8df0bd7fd23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344#discussion_r664079422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "altgraph";
> +  version = "0.17";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-HwWkcSJUL5cCjK94d1oJX75qJpm1CJ3oR361gxZ9aao=";
> +  };
> +

pythonImportsCheck and checkPhase?
