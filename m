From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configargparse: 1.3 -> 1.4
Date: Thu, 18 Mar 2021 11:06:15 +0000
Message-ID: <116540.rc596755343@nixpkgs.nixlore.dev>
In-Reply-To: <116540.rc595570943@nixpkgs.nixlore.dev>
References: <116540@nixpkgs.nixlore.dev> <116540.rc595570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116540#discussion_r596755343
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ConfigArgParse";
> -  version = "1.3";
> +  version = "1.4";
>  
>    src = fetchFromGitHub {
>      owner = "bw2";

Thanks. Fixed.

The package now follows PEP 0503.
