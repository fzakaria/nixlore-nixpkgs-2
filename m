From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Sun, 28 Feb 2021 20:00:47 +0000
Message-ID: <114501.rc584352296@nixpkgs.nixlore.dev>
In-Reply-To: <114501.rc584092310@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.rc584092310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r584352296
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -9,15 +9,19 @@
> [...]
> +, meshio
> +, mpi4py
> +, psutil
> +, openssh
>  }:
>  
>  buildPythonPackage rec {
>    name = "sfepy_${version}";

Done. No idea why or how that was there.
