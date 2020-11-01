From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ovito: 3.0.0 -> 3.3.1
Date: Sun, 01 Nov 2020 18:52:28 +0000
Message-ID: <102250.rc515657631@nixpkgs.nixlore.dev>
In-Reply-To: <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
References: <102250@nixpkgs.nixlore.dev> <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102250#discussion_r515657631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4272,7 +4272,7 @@ in {
>  
>    ovh = callPackage ../development/python-modules/ovh { };
>  
> -  ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito { pythonPackages = self; });
> +  ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito { python3Packages = self; });

```suggestion
  ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito { });
```
