From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: 0.20.0 -> 0.21.0
Date: Fri, 22 Oct 2021 17:02:31 +0000
Message-ID: <141042.rc734708775@nixpkgs.nixlore.dev>
In-Reply-To: <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
References: <141042@nixpkgs.nixlore.dev> <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141042#discussion_r734708775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -2,13 +2,13 @@
>  
>  let
>    # when upgrade znapzend, check versions of Perl libs here: https://github.com/oetiker/znapzend/blob/master/cpanfile
> -  # pinned versions are listed at https://github.com/oetiker/znapzend/blob/master/thirdparty/cpanfile-5.26.1.snapshot
> -  Mojolicious-8-35 = perlPackages.buildPerlPackage rec {
> +  # pinned versions are listed at https://github.com/oetiker/znapzend/blob/master/thirdparty/cpanfile-5.30.snapshot
> +  Mojolicious-8-73 = perlPackages.buildPerlPackage rec {

```suggestion
  Mojolicious' = perlPackages.buildPerlPackage rec {
```
Less changes for future updates.
