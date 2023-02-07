From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Tue, 07 Feb 2023 08:10:17 +0000
Message-ID: <211809.rc1098310017@nixpkgs.nixlore.dev>
In-Reply-To: <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1098310017
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -22905,12 +22905,12 @@ let
>      };
>    };
>  
> -  TemplateToolkit = buildPerlPackage {
> +  TemplateToolkit = buildPerlPackage rec {

```suggestion
  TemplateToolkit = buildPerlPackage {
```
