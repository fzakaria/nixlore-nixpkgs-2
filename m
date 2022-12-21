From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.molecule{,-docker}: init
Date: Wed, 21 Dec 2022 17:47:29 +0000
Message-ID: <156612.rc1054664354@nixpkgs.nixlore.dev>
In-Reply-To: <156612.patch.37b0af5e6ccb@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev> <156612.patch.37b0af5e6ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612#discussion_r1054664354
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, selinux-python
> +, subprocess-tee
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "molecule";
> +  version = "3.5.2";
> +  format = "setuptools";

For molecule 4.0.4 you could also use pyproject
