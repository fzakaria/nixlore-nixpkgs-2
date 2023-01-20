From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Fri, 20 Jan 2023 19:29:29 +0000
Message-ID: <211809.rc1082967835@nixpkgs.nixlore.dev>
In-Reply-To: <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.patch.24e6cc417e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1082967835
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -914,12 +914,12 @@ let
> [...]
>  
> -  AppSqitch = buildPerlModule {
> -    version = "1.1.0";
> +  AppSqitch = buildPerlModule rec {
> +    version = "1.3.1";
>      pname = "App-Sqitch";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.1.0.tar.gz";

Not a huge fan of these as https://github.com/stigtsp/nix-cpan would override them anyway when it's finished (afaict) :/
Not that the change is bad, it's just unnecessary
