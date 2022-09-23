From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pathspec: set pyproject format
Date: Fri, 23 Sep 2022 19:27:27 +0000
Message-ID: <190845.rc979004761@nixpkgs.nixlore.dev>
In-Reply-To: <190845.patch.420892537f2b@nixpkgs.nixlore.dev>
References: <190845@nixpkgs.nixlore.dev> <190845.patch.420892537f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190845#discussion_r979004761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
> @@ -5,11 +5,12 @@
>  
>  buildPythonPackage rec {
>    pname   = "pathspec";
> -  version = "0.9.0";
> +  version = "0.10.1";
> +  format = "pyproject";

```suggestion
  format = "pyproject";
  disabled = pythonOlder "3.7";
```
