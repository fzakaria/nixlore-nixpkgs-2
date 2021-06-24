From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwnck: make 3.36.0 default
Date: Thu, 24 Jun 2021 08:52:55 +0000
Message-ID: <127941.rc657757771@nixpkgs.nixlore.dev>
In-Reply-To: <127941.patch.8609f3fd20ed@nixpkgs.nixlore.dev>
References: <127941@nixpkgs.nixlore.dev> <127941.patch.8609f3fd20ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127941#discussion_r657757771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17063,9 +17063,9 @@ in
> [...]
>    libwmf = callPackage ../development/libraries/libwmf { };
>  
> -  libwnck = libwnck2;
> -  libwnck2 = callPackage ../development/libraries/libwnck { };
> -  libwnck3 = callPackage ../development/libraries/libwnck/3.x.nix { };
> +  libwnck = callPackage ../development/libraries/libwnck { };
> +  libwnck2 = callPackage ../development/libraries/libwnck/2.nix { };
> +  libwnck3 = libwnck;

```suggestion
```
Should we move this to aliases.nix?
