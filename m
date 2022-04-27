From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 15:01:03 +0000
Message-ID: <170618.rc859911074@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.1eaa0f5a7bb4@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.1eaa0f5a7bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859911074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3107,6 +3107,12 @@ in {
>  
>    fonttools = callPackage ../development/python-modules/fonttools { };
>  
> +  fontmake = callPackage ../development/python-modules/fontmake { };
> +
> +  openstep-plist = callPackage ../development/python-modules/openstep-plist { };
> +
> +  glyphsLib = callPackage ../development/python-modules/glyphsLib { };

```suggestion
  glyphslib = callPackage ../development/python-modules/glyphslib { };
```
or 
```suggestion
  glyphs-lib = callPackage ../development/python-modules/glyphs-lib { };
```
