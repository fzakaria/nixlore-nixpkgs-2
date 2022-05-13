From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Fri, 13 May 2022 17:24:42 +0000
Message-ID: <172413.rc872622166@nixpkgs.nixlore.dev>
In-Reply-To: <172413.r972572423@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.r972572423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r872622166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
> @@ -36,5 +36,6 @@ buildPerlPackage rec {
>      homepage = "https://reproducible-builds.org/";
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ pSub ];
> +    mainProgram = "strip-nondeterminism";

That shouldn't be necessary.
