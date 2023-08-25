From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:46:40 +0000
Message-ID: <249464.rc1305967323@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305967323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/solidpython/default.nix b/pkgs/development/python-modules/kikit/solidpython/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ply
> +    setuptools
> +    euclid3
> +
> +    prettytable
> +    oldPypng

We cannot do this in pythonPackages because it will cause collisions
