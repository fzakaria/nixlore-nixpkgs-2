From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.readme_renderer: 28.0 -> 29.0
Date: Wed, 24 Feb 2021 11:12:02 +0000
Message-ID: <114218.rc581870510@nixpkgs.nixlore.dev>
In-Reply-To: <114218.patch.62a76604dced@nixpkgs.nixlore.dev>
References: <114218@nixpkgs.nixlore.dev> <114218.patch.62a76604dced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114218#discussion_r581870510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readme_renderer/default.nix b/pkgs/development/python-modules/readme_renderer/default.nix
> @@ -1,40 +1,45 @@
> [...]
> +, pythonOlder
>  }:
>  
>  buildPythonPackage rec {
>    pname = "readme_renderer";
> -  version = "28.0";
> +  version = "29.0";
> +  disabled = pythonOlder "3.5";

```suggestion
  disabled = pythonOlder "3.6";
```
Support for 3.5 was dropped.
