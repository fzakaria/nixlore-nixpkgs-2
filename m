From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.5.2 -> 1.6.0-prerelease and to rPackages.nanonext dependencies
Date: Sat, 04 Feb 2023 01:28:32 +0000
Message-ID: <212537.rc1096441988@nixpkgs.nixlore.dev>
In-Reply-To: <212537.rc1095172639@nixpkgs.nixlore.dev>
References: <212537@nixpkgs.nixlore.dev> <212537.rc1095172639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212537#discussion_r1096441988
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

I asked the author and nanonext uses some recent features in nng's dev branch. Overall the dev branch is stable. Since nix's nng derivation is really just for nanonext at this point, I'd like to merge if you're okay with it. Nanonext won't build in nix otherwise. If anyone complains about the system dependency, I can role back and remove the R package for now.
