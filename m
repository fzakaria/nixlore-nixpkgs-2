From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.add-trailing-comma: 2.2.3 -> 2.3.0
Date: Sat, 29 Oct 2022 16:24:36 +0000
Message-ID: <195195.rc1008725807@nixpkgs.nixlore.dev>
In-Reply-To: <195195.rc990761322@nixpkgs.nixlore.dev>
References: <195195@nixpkgs.nixlore.dev> <195195.rc990761322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195195#discussion_r1008725807
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/add-trailing-comma/default.nix b/pkgs/development/python-modules/add-trailing-comma/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "add-trailing-comma";
> -  version = "2.2.3";
> +  version = "2.3.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

Upstream still have the [restriction](https://github.com/asottile/add-trailing-comma/blob/main/setup.cfg#L23) on the Python version.
