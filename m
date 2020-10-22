From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: init at 1.51c
Date: Thu, 22 Oct 2020 10:27:12 +0000
Message-ID: <100485.rc510051996@nixpkgs.nixlore.dev>
In-Reply-To: <100485.patch.49003ddddce5@nixpkgs.nixlore.dev>
References: <100485@nixpkgs.nixlore.dev> <100485.patch.49003ddddce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100485#discussion_r510051996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25084,6 +25084,11 @@ in
>  
>    instead-launcher = callPackage ../games/instead-launcher { };
>  
> +  # the package is splitted this way so iortcw forks could be easily built
> +  # with iortcwBare.overrideAttrs and put into NUR

```suggestion
  # the package is splitted this way so iortcw forks could be easily built with iortcwBare.overrideAttrs and put into NUR
```
