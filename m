From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configargparse: 1.3 -> 1.4
Date: Tue, 16 Mar 2021 22:01:36 +0000
Message-ID: <116540.rc595570943@nixpkgs.nixlore.dev>
In-Reply-To: <116540.patch.e3f4a83e6efa@nixpkgs.nixlore.dev>
References: <116540@nixpkgs.nixlore.dev> <116540.patch.e3f4a83e6efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116540#discussion_r595570943
X-GitHub-Login: SuperSandro2000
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

You forgot to update the hash.
