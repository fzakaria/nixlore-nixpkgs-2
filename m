From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Tue, 07 Feb 2023 07:49:15 +0000
Message-ID: <211809.rc1098291614@nixpkgs.nixlore.dev>
In-Reply-To: <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1098291614
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -914,12 +914,12 @@ let
>      };
>    };
>  
> -  AppSqitch = buildPerlModule {
> -    version = "1.1.0";
> +  AppSqitch = buildPerlModule rec {

```suggestion
  AppSqitch = buildPerlModule {
```
