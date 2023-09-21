From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add (pybktree and) umi_tools
Date: Thu, 21 Sep 2023 23:22:07 +0000
Message-ID: <197920.rc1333691371@nixpkgs.nixlore.dev>
In-Reply-To: <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev> <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920#discussion_r1333691371
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13449,6 +13451,10 @@ self: super: with self; {
>  
>    umodbus = callPackage ../development/python-modules/umodbus { };
>  
> +  umi_tools = callPackage ../development/python-modules/umi_tools {
> +    inherit (self) numpy pandas pysam future six regex scipy matplotlib pybktree;

are these needed? They should already be in the callPackages scope.

```suggestion
```
