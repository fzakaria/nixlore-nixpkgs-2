From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:14:13 +0000
Message-ID: <142825.rc739222361@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.a201d9744fee@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.a201d9744fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739222361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -17,12 +17,16 @@ let
>        buildDhallDirectoryPackage =
>          callPackage ../development/interpreters/dhall/build-dhall-directory-package.nix { };
>  
> +      buildDhallUrl =
> +        callPackage ../development/interpreters/dhall/build-dhall-url.nix { };

```suggestion
      buildDhallUrl = callPackage ../development/interpreters/dhall/build-dhall-url.nix { };
```
