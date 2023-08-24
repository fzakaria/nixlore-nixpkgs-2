From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.flask_*: rename
Date: Thu, 24 Aug 2023 12:52:48 +0000
Message-ID: <250993.rc1304276705@nixpkgs.nixlore.dev>
In-Reply-To: <250993.rc1303943352@nixpkgs.nixlore.dev>
References: <250993@nixpkgs.nixlore.dev> <250993.rc1303943352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250993#discussion_r1304276705
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-principal/default.nix b/pkgs/development/python-modules/flask-principal/default.nix
> @@ -1,7 +1,7 @@
>  { lib, buildPythonPackage, fetchPypi, flask, blinker, nose }:
>  
>  buildPythonPackage rec {
> -  pname = "Flask-Principal";
> +  pname = "flask-principal";

Thanks!
You are right, it seems that the cache has remained.
I also updated the hash to the SRI hash.
