From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.open-garage: 0.1.6 -> 0.2.0
Date: Fri, 12 Nov 2021 21:20:46 +0000
Message-ID: <145679.rc748592299@nixpkgs.nixlore.dev>
In-Reply-To: <145679.patch.f70401b07dff@nixpkgs.nixlore.dev>
References: <145679@nixpkgs.nixlore.dev> <145679.patch.f70401b07dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145679#discussion_r748592299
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

It seems that it technically still supports Python 3.5: https://github.com/Danielhiversen/pyOpenGarage/blob/master/setup.py

But well, don't think it matters too much.
