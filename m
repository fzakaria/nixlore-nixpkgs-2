From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use sqlalchemy 1.3.x for mautrix-telegram
Date: Sun, 20 Jun 2021 16:27:21 +0000
Message-ID: <127486.rc654958566@nixpkgs.nixlore.dev>
In-Reply-To: <127486.patch.74ea230729b3@nixpkgs.nixlore.dev>
References: <127486@nixpkgs.nixlore.dev> <127486.patch.74ea230729b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127486#discussion_r654958566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8121,7 +8121,9 @@ in {
>  
>    spyder-kernels_0_5 = callPackage ../development/python-modules/spyder-kernels/0.x.nix { };
>  
> -  sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
> +  sqlalchemy_1_3 = callPackage ../development/python-modules/sqlalchemy/1.3.nix { };
> +  sqlalchemy_1_4 = callPackage ../development/python-modules/sqlalchemy/1.4.nix { };
> +  sqlalchemy = self.sqlalchemy_1_4;

```suggestion
  sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
```
