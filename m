From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Sat, 31 Dec 2022 13:12:44 +0000
Message-ID: <207359.rc1059642526@nixpkgs.nixlore.dev>
In-Reply-To: <207359.patch.59742a5e0446@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.patch.59742a5e0446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1059642526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
> @@ -30,6 +30,5 @@ buildOctavePackage rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ KarlJoad ];
>      description = "GNU Octave bindings to PROJ library for cartographic projections and CRS transformations";
> -    broken = true; # error: unlink: operation failed: No such file or directory

Nit: Maybe title this commit: `octavePackages.octproj: unmark as broken`.
