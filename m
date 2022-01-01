From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Sat, 01 Jan 2022 13:07:13 +0000
Message-ID: <152744.rc777108328@nixpkgs.nixlore.dev>
In-Reply-To: <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev> <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#discussion_r777108328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32079,6 +32079,8 @@ with pkgs;
>    };
>    tlaplusToolbox = callPackage ../applications/science/logic/tlaplus/toolbox.nix {};
>  
> +  tlauncher = callPackage ../games/tlauncher/default.nix {};

```suggestion
  tlauncher = callPackage ../games/tlauncher { };
```
