From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ospd: init at 21.4.3
Date: Sat, 11 Sep 2021 20:01:34 +0000
Message-ID: <137034.rc706663523@nixpkgs.nixlore.dev>
In-Reply-To: <137034.rc706627881@nixpkgs.nixlore.dev>
References: <137034@nixpkgs.nixlore.dev> <137034.rc706627881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137034#discussion_r706663523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ospd/default.nix b/pkgs/development/python-modules/ospd/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ospd";
> +  version = "21.4.3";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";

I am not sure but now I would rather use meta.platforms because disabled is points to the python interpreter if something is now allowed.
