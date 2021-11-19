From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Fri, 19 Nov 2021 12:29:01 +0000
Message-ID: <142826.rc753151747@nixpkgs.nixlore.dev>
In-Reply-To: <142826.patch.7769bdce1376@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.patch.7769bdce1376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r753151747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -15,15 +15,15 @@
>  
>  buildPythonPackage rec {
>    pname = "ludios_wpull";
> -  version = "3.0.7";
> +  version = "3.0.9";
>  
>    disabled = (!isPy3k) || (pythonAtLeast "3.8");

```suggestion
  disabled = pythonAtLeast "3.8";
```
The project does not support python2 anymore https://github.com/ArchiveTeam/ludios_wpull/blob/master/setup.py#L81
