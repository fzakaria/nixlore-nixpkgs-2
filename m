From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Thu, 21 Sep 2023 19:11:43 +0000
Message-ID: <250633.rc1333497984@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1333497984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4845,6 +4845,8 @@ self: super: with self; {
>  
>    hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
>  
> +  horizon-eda = toPythonModule (callPackage ../applications/science/electronics/horizon-eda/module.nix { });

```suggestion
  horizon-eda = toPythonModule (callPackage ../development/python-modules/horizon-eda { });
```
