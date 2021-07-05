From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{altgraph,pyinstaller-hooks-contrib,macholib,PyInstaller,keyboard}: init at {0.17,2021.2,1.14,4.3,0.13.5}
Date: Mon, 05 Jul 2021 18:14:38 +0000
Message-ID: <129344.rc664078816@nixpkgs.nixlore.dev>
In-Reply-To: <129344.patch.9819e0ac74e8@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev> <129344.patch.9819e0ac74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344#discussion_r664078816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5333,6 +5339,10 @@ in {
>  
>    pyisy = callPackage ../development/python-modules/pyisy { };
>  
> +  PyInstaller = callPackage ../development/python-modules/PyInstaller { };

```suggestion
  pyinstaller = callPackage ../development/python-modules/pyinstaller { };
```
