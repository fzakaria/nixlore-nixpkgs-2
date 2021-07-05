From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{altgraph,pyinstaller-hooks-contrib,macholib,PyInstaller,keyboard}: init at {0.17,2021.2,1.14,4.3,0.13.5}
Date: Mon, 05 Jul 2021 18:16:54 +0000
Message-ID: <129344.rc664079472@nixpkgs.nixlore.dev>
In-Reply-To: <129344.patch.2e3d9cd1fda9@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev> <129344.patch.2e3d9cd1fda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344#discussion_r664079472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/PyInstaller/default.nix b/pkgs/development/python-modules/PyInstaller/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    macholib
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Freeze (package) Python programs into stand-alone executables";
> +    homepage = "http://www.pyinstaller.org";

```suggestion
    homepage = "https://www.pyinstaller.org/";
```
