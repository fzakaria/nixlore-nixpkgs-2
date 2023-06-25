From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.micawber: 0.5.4 -> 0.5.5
Date: Sun, 25 Jun 2023 18:43:34 +0000
Message-ID: <239664.rc1241262284@nixpkgs.nixlore.dev>
In-Reply-To: <239664.patch.2bd7b1e147ac@nixpkgs.nixlore.dev>
References: <239664@nixpkgs.nixlore.dev> <239664.patch.2bd7b1e147ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239664#discussion_r1241262284
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
> @@ -1,19 +1,29 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "micawber";
> -  version = "0.5.4";
> +  version = "0.5.5";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";

why disable when it official supports all versions down to 2.6?

https://pypi.org/project/micawber/
