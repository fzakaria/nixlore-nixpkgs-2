From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.attrs: 22.1.0 -> 22.2.0
Date: Thu, 29 Dec 2022 12:00:40 +0000
Message-ID: <207458.rc1058912804@nixpkgs.nixlore.dev>
In-Reply-To: <207458.patch.67dd2282afa4@nixpkgs.nixlore.dev>
References: <207458@nixpkgs.nixlore.dev> <207458.patch.67dd2282afa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207458#discussion_r1058912804
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs/default.nix b/pkgs/development/python-modules/attrs/default.nix
> @@ -7,12 +7,12 @@
>  
>  buildPythonPackage rec {
>    pname = "attrs";
> -  version = "22.1.0";
> -  disabled = pythonOlder "3.5";
> +  version = "22.2.0";
> +  disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.6";
  format = "pyproject";
```
