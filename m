From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 12:35:54 +0000
Message-ID: <172413.rc890104410@nixpkgs.nixlore.dev>
In-Reply-To: <172413.rc872622166@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.rc872622166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890104410
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
> @@ -36,5 +36,6 @@ buildPerlPackage rec {
>      homepage = "https://reproducible-builds.org/";
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ pSub ];
> +    mainProgram = "strip-nondeterminism";

Ok, this is addressed by #176398 so you can remove those overrides.
