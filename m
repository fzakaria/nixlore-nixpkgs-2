From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wit: init at 6.0.0
Date: Thu, 27 May 2021 01:01:04 +0000
Message-ID: <124548.rc640218237@nixpkgs.nixlore.dev>
In-Reply-To: <124548.patch.d11c50e4cdaf@nixpkgs.nixlore.dev>
References: <124548@nixpkgs.nixlore.dev> <124548.patch.d11c50e4cdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124548#discussion_r640218237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wit/default.nix b/pkgs/development/python-modules/wit/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +  version = "6.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0y1m33anfsfd1aq4w2zz8s7c8ifhhxnvyxl75apaq37f8z0qlfqm";
> +  };
> +
> +  propagatedBuildInputs =  [ requests prompt_toolkit ];

Missing meta, checkPhase and importsCheck.
