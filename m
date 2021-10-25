From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.X11XCB: pull upstream fix for parallel build
Date: Mon, 25 Oct 2021 05:12:04 +0000
Message-ID: <142642.rc735261009@nixpkgs.nixlore.dev>
In-Reply-To: <142642.patch.67c0bab53b03@nixpkgs.nixlore.dev>
References: <142642@nixpkgs.nixlore.dev> <142642.patch.67c0bab53b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142642#discussion_r735261009
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -24512,6 +24512,13 @@ let
>        url = "mirror://cpan/authors/id/M/MS/MSTPLBG/X11-XCB-0.18.tar.gz";
>        sha256 = "1cjpghw7cnackw20lbd7yzm222kz5bnrwz52f8ay24d1f4pwrnxf";
>      };
> +    patches = [
> +      # Pull unstream fix for parallel build failure

Just a typo:

```suggestion
      # Pull upstream fix for parallel build failure
```
