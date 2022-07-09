From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: 2.2 -> 3.0
Date: Sat, 09 Jul 2022 01:57:02 +0000
Message-ID: <180745.rc917206586@nixpkgs.nixlore.dev>
In-Reply-To: <180745.patch.e6bac2b1d8ac@nixpkgs.nixlore.dev>
References: <180745@nixpkgs.nixlore.dev> <180745.patch.e6bac2b1d8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180745#discussion_r917206586
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17713,7 +17713,7 @@ with pkgs;
>  
>    ghcid = haskellPackages.ghcid.bin;
>  
> -  graphia = libsForQt5.callPackage ../applications/science/misc/graphia { };
> +  graphia = libsForQt514.callPackage ../applications/science/misc/graphia { };

```suggestion
  graphia = libsForQt514.callPackage ../applications/science/misc/graphia { 
    stdenv = gcc10Stdenv;
  };
```
