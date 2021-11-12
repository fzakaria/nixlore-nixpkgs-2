From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof-mac: add pythonImportsCheck
Date: Fri, 12 Nov 2021 20:14:39 +0000
Message-ID: <145665.rc748560626@nixpkgs.nixlore.dev>
In-Reply-To: <145665.patch.0d6fceb24a7a@nixpkgs.nixlore.dev>
References: <145665@nixpkgs.nixlore.dev> <145665.patch.0d6fceb24a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145665#discussion_r748560626
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/spoof-mac/default.nix b/pkgs/tools/networking/spoof-mac/default.nix
> @@ -13,8 +13,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ docopt ];
>  
> -  # No tests
> -  doCheck = false;

You can keep this line, it doesn't influence `pythonImportsCheck` and AFAIK it is faster since it doesn't run a `checkPhase`: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
