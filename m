From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.f90nml: init at 1.4.1
Date: Wed, 01 Jun 2022 00:20:59 +0000
Message-ID: <164272.rc886226520@nixpkgs.nixlore.dev>
In-Reply-To: <164272.patch.5a17895aea13@nixpkgs.nixlore.dev>
References: <164272@nixpkgs.nixlore.dev> <164272.patch.5a17895aea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164272#discussion_r886226520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/f90nml/default.nix b/pkgs/development/python-modules/f90nml/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-nfMSqhO5whk28FnKuatAr+vCgPGrVOaFTDhz0Le3hlw=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false;

There are tests https://github.com/marshallward/f90nml we want to execute and a pythonImportsCheck is missing.
