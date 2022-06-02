From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.f90nml: init at 1.4.1
Date: Thu, 02 Jun 2022 09:54:57 +0000
Message-ID: <164272.rc887778996@nixpkgs.nixlore.dev>
In-Reply-To: <164272.rc886226520@nixpkgs.nixlore.dev>
References: <164272@nixpkgs.nixlore.dev> <164272.rc886226520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164272#discussion_r887778996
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

You probably need to fetch from github for that to work.
