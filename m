From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pkg/swiftlint
Date: Thu, 18 Jul 2024 17:55:54 +0000
Message-ID: <250032.rc1683268596@nixpkgs.nixlore.dev>
In-Reply-To: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev> <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032#discussion_r1683268596
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20095,6 +20095,8 @@ with pkgs;
>  
>    swiftformat = callPackage ../development/tools/swiftformat { };
>  
> +  swiftlint = callPackage ../development/tools/swiftlint { };
> +

When the package file is moved to `pkgs/by-name/sw/swiftlint/package.nix` this change is no longer needed:
```suggestion
```
