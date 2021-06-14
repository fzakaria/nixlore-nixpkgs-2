From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypdt: init at 0.8.0
Date: Mon, 14 Jun 2021 13:23:21 +0000
Message-ID: <126749.rc650942564@nixpkgs.nixlore.dev>
In-Reply-To: <126749.rc650529603@nixpkgs.nixlore.dev>
References: <126749@nixpkgs.nixlore.dev> <126749.rc650529603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126749#discussion_r650942564
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdt/default.nix b/pkgs/development/python-modules/pypdt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck = false; # no tests
> +  pythonImportsCheck = [ "pypdt" ];
> +
> +  meta = with lib; {
> +    description = "Python package for high-energy and nuclear physics Particle Data Table and Particle ID code interpretation";
> +    homepage = "https://gitlab.com/hepcedar/pypdt";
> +    license = licenses.unfree;

Upstream issue: https://gitlab.com/hepcedar/pypdt/-/issues/1
