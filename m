From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] percona: add some tools and new versions
Date: Thu, 11 Nov 2021 14:09:44 +0000
Message-ID: <144578.rc747530079@nixpkgs.nixlore.dev>
In-Reply-To: <144578.patch.584251d8fe42@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev> <144578.patch.584251d8fe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578#discussion_r747530079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21041,6 +21041,8 @@ with pkgs;
>    nginx-sso = callPackage ../servers/nginx-sso { };
>  
>    percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };
> +  percona-server57 = callPackage ../servers/sql/percona/5.7.x.nix { };
> +  percona-server80 = callPackage ../servers/sql/percona/8.0.x.nix { };

```suggestion
  percona-server56 = callPackage ../servers/sql/percona/5.6.nix { };
  percona-server57 = callPackage ../servers/sql/percona/5.7.nix { };
  percona-server80 = callPackage ../servers/sql/percona/8.0.nix { };
```
