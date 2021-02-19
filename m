From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.{FunctionParameters,TieHashMethod,TestPostgreSQL}: init
Date: Fri, 19 Feb 2021 14:12:11 +0000
Message-ID: <113687.rc579213198@nixpkgs.nixlore.dev>
In-Reply-To: <113687.patch.4f07645f6f84@nixpkgs.nixlore.dev>
References: <113687@nixpkgs.nixlore.dev> <113687.patch.4f07645f6f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113687#discussion_r579213198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8449,6 +8449,20 @@ let
> [...]
> +    version = "2.001003";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/M/MA/MAUKE/Function-Parameters-2.001003.tar.gz";
> +      sha256 = "eaa22c6b43c02499ec7db0758c2dd218a3b2ab47a714b2bdf8010b5ee113c242";
> +    };
> +    buildInputs = [ DirSelf TestFatal ];
> +    meta = {
> +      description = "Define functions and methods with parameter lists ("subroutine signatures")";

```suggestion
      description = "Define functions and methods with parameter lists (\"subroutine signatures\")";
```
