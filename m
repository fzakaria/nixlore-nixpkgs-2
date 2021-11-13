From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.open-garage: 0.1.6 -> 0.2.0
Date: Sat, 13 Nov 2021 00:09:10 +0000
Message-ID: <145679.rc748649303@nixpkgs.nixlore.dev>
In-Reply-To: <145679.rc748592299@nixpkgs.nixlore.dev>
References: <145679@nixpkgs.nixlore.dev> <145679.rc748592299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145679#discussion_r748649303
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-garage/default.nix b/pkgs/development/python-modules/open-garage/default.nix
> @@ -8,15 +8,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "open-garage";
> -  version = "0.1.6";
> +  version = "0.2.0";
> +  format = "setuptools";
>  
> -  disabled = pythonOlder "3.5";
> +  disabled = pythonOlder "3.6";

> It would. Python 3.5 is EOL for a little over a year. I doubt that a lot people are running Home Assistant with Python < 3.8 but you never know.

BTW, this is quite unlikely. We don't package Python 3.5 anymore (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/default.nix).
