From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytorch-lightning: 1.6.5 -> 1.8.0
Date: Wed, 09 Nov 2022 21:34:20 +0000
Message-ID: <198943.rc1018435155@nixpkgs.nixlore.dev>
In-Reply-To: <198943.patch.e7f3f75df2aa@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev> <198943.patch.e7f3f75df2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943#discussion_r1018435155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -1,39 +1,28 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "PyTorchLightning";
> -    repo = pname;
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-CgD5g5nhz2DI4gOQyPl8/Cq6wWHzL0ALgOB5SgUOgaI=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-3v+bx5eOzryPReiBre9l3I2fRVTojDsGT4BYfzKrFY0=";

Usually there is no reason to switch back, or is there one here?
