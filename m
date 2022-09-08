From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replibyte: init at 0.9.7
Date: Thu, 08 Sep 2022 18:59:50 +0000
Message-ID: <189473.rc966322125@nixpkgs.nixlore.dev>
In-Reply-To: <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
References: <189473@nixpkgs.nixlore.dev> <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189473#discussion_r966322125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14272,6 +14272,8 @@ with pkgs;
>  
>    rasm = callPackage ../development/compilers/rasm { };
>  
> +  replibyte = callPackage ../development/tools/database/replibyte { };

```suggestion
  replibyte = callPackage ../development/tools/database/replibyte {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
