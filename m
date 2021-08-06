From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit: init at 3.2.7, js2py: init at 0.71, pyjsparser: init at 2.7.1
Date: Fri, 06 Aug 2021 07:21:03 +0000
Message-ID: <132796.rc684005929@nixpkgs.nixlore.dev>
In-Reply-To: <132796.patch.8264612b7470@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev> <132796.patch.8264612b7470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796#discussion_r684005929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5483,6 +5483,8 @@ in
>  
>    godot-server = callPackage ../development/tools/godot/server.nix { };
>  
> +  gdtoolkit = python3Packages.callPackage ../development/python-modules/gdtoolkit/default.nix {};

```suggestion
  gdtoolkit = python3Packages.callPackage ../development/python-modules/gdtoolkit { };
```
