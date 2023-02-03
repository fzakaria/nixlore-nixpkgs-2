From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.5.2 -> 1.6.0-prerelease and to rPackages.nanonext dependencies
Date: Fri, 03 Feb 2023 00:53:59 +0000
Message-ID: <212537.rc1095240683@nixpkgs.nixlore.dev>
In-Reply-To: <212537.rc1095172639@nixpkgs.nixlore.dev>
References: <212537@nixpkgs.nixlore.dev> <212537.rc1095172639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212537#discussion_r1095240683
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
> @@ -2,13 +2,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "nng";
> -  version = "1.5.2";
> +  version = "1.6.0-prerelease";

Sure, understood. I added nng just for nanonext, which wasn't building successfully otherwise. I'll ask the nanonext author why this dev version was introduced
