From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Tue, 12 Jul 2022 13:15:13 +0000
Message-ID: <179990.rc918955648@nixpkgs.nixlore.dev>
In-Reply-To: <179990.patch.551cd8fa3d3a@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.patch.551cd8fa3d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r918955648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
> @@ -4,12 +4,12 @@
>  buildPythonPackage rec {
>    pname = "pygame_sdl2";
>    version = "2.1.0";
> -  renpy_version = "7.2.0";
> +  renpy_version = "8.0.0";
>    name = "${pname}-${version}-${renpy_version}";

```suggestion
```
Can we get this from renpy? Something like ``${lib.versions.majorMinor renpy.version}.${lib.versions.patch renpy.version}

Also we should add a comment to renpy to update bot at the same time.
