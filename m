From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: remove
Date: Mon, 30 Nov 2020 03:29:10 +0000
Message-ID: <105421.rc532329483@nixpkgs.nixlore.dev>
In-Reply-To: <105421.patch.1fd8d571edc6@nixpkgs.nixlore.dev>
References: <105421@nixpkgs.nixlore.dev> <105421.patch.1fd8d571edc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105421#discussion_r532329483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -41,6 +41,7 @@ mapAliases ({
>    ag = silver-searcher; # added 2018-04-25
>    aircrackng = aircrack-ng; # added 2016-01-14
>    alienfx = throw "alienfx has been removed."; # added 2019-12-08
> +  aleth = throw "aleth (previously packaged as cpp_ethereum) has been removed; abandoned upstream."; # added 2020-11-30

Why are you adding this? This package was never in nixpkgs.
