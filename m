From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 00:59:11 +0000
Message-ID: <255043.rc1325216144@nixpkgs.nixlore.dev>
In-Reply-To: <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev> <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#discussion_r1325216144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15541,6 +15541,8 @@ with pkgs;
>  
>    bfc = callPackage ../development/compilers/bfc { };
>  
> +  bigeye-cli = python3Packages.callPackage ../tools/admin/bigeye-cli { };

```suggestion
  bigeye-cli = callPackage ../tools/admin/bigeye-cli { };
```
