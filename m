From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 0.7.1
Date: Sun, 21 Mar 2021 02:50:47 +0000
Message-ID: <107147.rc598211295@nixpkgs.nixlore.dev>
In-Reply-To: <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev> <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147#discussion_r598211295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -55,6 +55,7 @@ let
>  
>      # Packages that don't fit the default model
>      ansible = callPackage ./ansible {};
> +    checkly = callPackage ./checkly {};

```suggestion
    checkly = callPackage ./checkly { };
```
