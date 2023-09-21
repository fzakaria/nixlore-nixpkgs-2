From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Thu, 21 Sep 2023 12:36:56 +0000
Message-ID: <249464.rc1332984454@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305967323@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305967323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1332984454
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

hmmm, I see. Then kitkit cannot live like this in pythonPackages and should be moved somewhere close to kicat. We don't have package sets in pythonPackages.
