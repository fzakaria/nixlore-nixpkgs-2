From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mdutils: init at 1.4.0
Date: Tue, 26 Jul 2022 15:57:17 +0000
Message-ID: <182634.rc930142466@nixpkgs.nixlore.dev>
In-Reply-To: <182634.patch.c9e81d32fa20@nixpkgs.nixlore.dev>
References: <182634@nixpkgs.nixlore.dev> <182634.patch.c9e81d32fa20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182634#discussion_r930142466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-mZtwJzQllxavcgrD5Bb1ZxL/Su6rxVGSpTUuPPXypGM=";
> +  };
> +
> +  # Tests are not in the PyPI package.

Then please fetchFromGithub.
