From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 10.14.0 -> 11.0.0
Date: Fri, 30 Sep 2022 13:43:21 +0000
Message-ID: <193703.rc984611278@nixpkgs.nixlore.dev>
In-Reply-To: <193703.patch.d1d4fff9ddac@nixpkgs.nixlore.dev>
References: <193703@nixpkgs.nixlore.dev> <193703.patch.d1d4fff9ddac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193703#discussion_r984611278
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aioesphomeapi";
> -  version = "10.14.0";
> +  version = "11.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

See https://github.com/esphome/aioesphomeapi/releases/tag/v11.0.0

> Breaking Changes
> Bump min python to 3.9 (https://github.com/esphome/aioesphomeapi/pull/265) @jesserockz 

```suggestion
  disabled = pythonOlder "3.9";
```
