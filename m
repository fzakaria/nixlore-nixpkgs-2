From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils: support cross compilation
Date: Thu, 03 Aug 2023 14:25:56 +0000
Message-ID: <246954.rc1283286691@nixpkgs.nixlore.dev>
In-Reply-To: <246954.patch.1b64bc6920d0@nixpkgs.nixlore.dev>
References: <246954@nixpkgs.nixlore.dev> <246954.patch.1b64bc6920d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246954#discussion_r1283286691
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9171,19 +9171,15 @@ with self; {
>      };
>    };
>  
> -  FileBaseDir = buildPerlModule {
> -    version = "0.08";
> +  FileBaseDir = buildPerlPackage {
> +    version = "v0.09";

```suggestion
    version = "0.09";
```
