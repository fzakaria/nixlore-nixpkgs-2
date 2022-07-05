From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:04:41 +0000
Message-ID: <177530.rc913671001@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913671001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7823,12 +7823,22 @@ in {
>  
>    pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
>  
> +  pyqt6-builder = callPackage ../development/python-modules/pyqt-builder/6.x.nix { };

```suggestion
  pyqt6-builder = callPackage ../development/python-modules/pyqt-builder/6.nix { };
```
