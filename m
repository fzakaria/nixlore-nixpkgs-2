From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: 1.2.0.2 -> 1.3.0.2
Date: Tue, 26 Apr 2022 11:16:27 +0000
Message-ID: <169975.rc858590427@nixpkgs.nixlore.dev>
In-Reply-To: <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
References: <169975@nixpkgs.nixlore.dev> <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169975#discussion_r858590427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -30,14 +53,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    gamedatadir = "/share/games/${pname}";
>  
>    installPhase = ''
> -
>      bindir=$out/bin
>  
>      mkdir -p $bindir $out/$gamedatadir

Please use copyDesktopItems instead of manually copying the file.
