From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhallPackages.dhall-cloudformation: init at 0.9.64
Date: Sat, 30 Jul 2022 19:28:33 +0000
Message-ID: <183813.rc933880167@nixpkgs.nixlore.dev>
In-Reply-To: <183813.patch.4067563a895e@nixpkgs.nixlore.dev>
References: <183813@nixpkgs.nixlore.dev> <183813.patch.4067563a895e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183813#discussion_r933880167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -35,6 +35,9 @@ let
>  
>          lib = import ../development/dhall-modules/lib.nix { inherit lib; };
>  
> +        dhall-cloudformation =
> +          callPackage ../development/dhall-modules/dhall-cloudformation.nix { };

```suggestion
        dhall-cloudformation = callPackage ../development/dhall-modules/dhall-cloudformation.nix { };
```
