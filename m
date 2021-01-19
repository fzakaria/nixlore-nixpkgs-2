From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crccheck: 0.6 -> 1.0
Date: Tue, 19 Jan 2021 15:34:47 +0000
Message-ID: <109961.rc560268002@nixpkgs.nixlore.dev>
In-Reply-To: <109961.patch.237dcf208abe@nixpkgs.nixlore.dev>
References: <109961@nixpkgs.nixlore.dev> <109961.patch.237dcf208abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109961#discussion_r560268002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +let
>    pname = "crccheck";
> -  version = "0.6";
> +  version = "1.0";
> +in buildPythonPackage {
> +  inherit pname version;
>  
>    buildInputs = [ nose ];

According to their setup.py https://sourceforge.net/p/crccheck/code/ci/default/tree/setup.py this is a checkInputs.
