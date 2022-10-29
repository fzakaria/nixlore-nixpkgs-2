From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.add-trailing-comma: 2.2.3 -> 2.3.0
Date: Sat, 29 Oct 2022 16:32:20 +0000
Message-ID: <195195.rc1008726709@nixpkgs.nixlore.dev>
In-Reply-To: <195195.rc990761322@nixpkgs.nixlore.dev>
References: <195195@nixpkgs.nixlore.dev> <195195.rc990761322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195195#discussion_r1008726709
X-GitHub-Login: gador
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

Ah, I just looked at the removed classifiers, you're right
