From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 03 Aug 2022 21:36:01 +0000
Message-ID: <183099.rc937158527@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937158527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -649,6 +649,8 @@ in {
>  
>    argon2-cffi-bindings = callPackage ../development/python-modules/argon2-cffi-bindings { };
>  
> +  argparse_addons = callPackage ../development/python-modules/argparse_addons { };

```suggestion
  argparse-addons = callPackage ../development/python-modules/argparse-addons { };
```
