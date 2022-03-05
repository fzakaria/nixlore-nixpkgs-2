From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 15:40:50 +0000
Message-ID: <162624.rc820117442@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820117442
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5142,6 +5142,10 @@ in {
>  
>    mkdocs = callPackage ../development/python-modules/mkdocs { };
>  
> +  mkdocs-material = self.callPackage ../development/python-modules/mkdocs-material { };
> +
> +  mkdocs-material-extensions = self.callPackage ../development/python-modules/mkdocs-material-extensions { };

```suggestion
  mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };

  mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material-extensions { };
```
