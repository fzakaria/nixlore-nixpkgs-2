From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:04:06 +0000
Message-ID: <177530.rc913670539@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913670539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7823,12 +7823,22 @@ in {
> [...]
>  
> +  pyqt6-builder = callPackage ../development/python-modules/pyqt-builder/6.x.nix { };
> +
>    pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix { };
>  
>    pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix { };
>  
> +  pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };

```suggestion
  pyqt4 = callPackage ../development/python-modules/pyqt/4.nix { };

  pyqt5 = callPackage ../development/python-modules/pyqt/5.nix { };

  pyqt6 = callPackage ../development/python-modules/pyqt/6.nix { };
```

I know this is a bit unrelated but the shorter name without x is nicer.
