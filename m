From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Wed, 23 Jun 2021 11:20:50 +0000
Message-ID: <127829.rc656999554@nixpkgs.nixlore.dev>
In-Reply-To: <127829.patch.97d56c16c69a@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.patch.97d56c16c69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r656999554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1337,6 +1337,8 @@ in {
>  
>    connect-box = callPackage ../development/python-modules/connect_box { };
>  
> +  connection_pool = callPackage ../development/python-modules/connection_pool { };

```suggestion
  connection-pool = callPackage ../development/python-modules/connection-pool { };
```
