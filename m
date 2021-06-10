From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrcli: init at 1.1.1
Date: Thu, 10 Jun 2021 18:37:06 +0000
Message-ID: <126515.rc649431291@nixpkgs.nixlore.dev>
In-Reply-To: <126515.patch.069d3c8abd62@nixpkgs.nixlore.dev>
References: <126515@nixpkgs.nixlore.dev> <126515.patch.069d3c8abd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126515#discussion_r649431291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -407,6 +407,8 @@ in {
>  
>    angr = callPackage ../development/python-modules/angr { };
>  
> +  angrcli = callPackage ../development/python-modules/angrcli { };

```suggestion
  angrcli = callPackage ../development/python-modules/angrcli {
    inherit (pkgs) coreutils;
  };
```
