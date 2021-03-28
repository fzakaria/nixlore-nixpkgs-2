From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodepy-runtime: init at 1.7.3; pythonPackages.localimport: init at 1.7.3
Date: Sun, 28 Mar 2021 05:52:33 +0000
Message-ID: <117856.rc602835687@nixpkgs.nixlore.dev>
In-Reply-To: <117856.patch.1a56d59c6c69@nixpkgs.nixlore.dev>
References: <117856@nixpkgs.nixlore.dev> <117856.patch.1a56d59c6c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117856#discussion_r602835687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localimport/default.nix b/pkgs/development/python-modules/localimport/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "localimport";
> +  version = "1.7.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-p7ACOzJRwH9hICMcxtVt/r+twEoFsDxPKGuarFnFIbo=";
> +  };
> +

Missing pythonImportsCheck and checkPhase.
