From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 23:41:42 +0000
Message-ID: <169611.rc855666993@nixpkgs.nixlore.dev>
In-Reply-To: <169611.patch.b6aeb25bec1d@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev> <169611.patch.b6aeb25bec1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611#discussion_r855666993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10218,7 +10218,9 @@ in {
>  
>    tox = callPackage ../development/python-modules/tox { };
>  
> -  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss { };
> +  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss {
> +    inherit asn1crypto pkgconfig;
> +  };

```suggestion
  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss { };
```
