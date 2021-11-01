From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachecontrol: 0.12.6 -> 0.12.8
Date: Mon, 01 Nov 2021 09:41:03 +0000
Message-ID: <143986.rc740074586@nixpkgs.nixlore.dev>
In-Reply-To: <143986.rc739808359@nixpkgs.nixlore.dev>
References: <143986@nixpkgs.nixlore.dev> <143986.rc739808359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143986#discussion_r740074586
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +, requests
>  }:
>  
>  buildPythonPackage rec {
> -  version = "0.12.6";
> -  pname = "CacheControl";
> +  version = "0.12.8";
> +  pname = "cachecontrol";

Updated, thanks.
