From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Mon, 25 Sep 2023 09:32:27 +0000
Message-ID: <254309.rc1335633260@nixpkgs.nixlore.dev>
In-Reply-To: <254309.rc1328654516@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.rc1328654516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1335633260
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -26,6 +27,10 @@ buildPythonPackage rec {
>      hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
>    };
>  
> +  nativeBuildInputs = [
> +    flit

Preferred solution here is to patch the pyproject.toml.
