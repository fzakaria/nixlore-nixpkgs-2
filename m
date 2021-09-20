From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.7 -> 6.8
Date: Mon, 20 Sep 2021 12:09:41 +0000
Message-ID: <138063.rc712106903@nixpkgs.nixlore.dev>
In-Reply-To: <138063.patch.1165533fc3f5@nixpkgs.nixlore.dev>
References: <138063@nixpkgs.nixlore.dev> <138063.patch.1165533fc3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138063#discussion_r712106903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14767,7 +14769,8 @@ with pkgs;
>    texinfo4 = texinfo413;
>    texinfo5 = callPackage ../development/tools/misc/texinfo/5.2.nix { };
>    texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
> -  texinfo6 = callPackage ../development/tools/misc/texinfo/6.7.nix { };
> +  texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm

```suggestion
  texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
```
