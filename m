From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Wed, 10 Nov 2021 16:12:06 +0000
Message-ID: <144076.rc746747162@nixpkgs.nixlore.dev>
In-Reply-To: <144076.patch.a1933f6a9d06@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev> <144076.patch.a1933f6a9d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#discussion_r746747162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -20,13 +20,17 @@ let
>        buildDhallUrl =
>          callPackage ../development/interpreters/dhall/build-dhall-url.nix { };
>  
> +      generateDhallDirectoryPackage =
> +        callPackage ../development/interpreters/dhall/generate-dhall-directory-package.nix { };

```suggestion
      generateDhallDirectoryPackage = callPackage ../development/interpreters/dhall/generate-dhall-directory-package.nix { };
```
