From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: remove
Date: Mon, 30 Nov 2020 03:32:10 +0000
Message-ID: <105421.rc532330201@nixpkgs.nixlore.dev>
In-Reply-To: <105421.rc532329483@nixpkgs.nixlore.dev>
References: <105421@nixpkgs.nixlore.dev> <105421.rc532329483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105421#discussion_r532330201
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -41,6 +41,7 @@ mapAliases ({
>    ag = silver-searcher; # added 2018-04-25
>    aircrackng = aircrack-ng; # added 2016-01-14
>    alienfx = throw "alienfx has been removed."; # added 2019-12-08
> +  aleth = throw "aleth (previously packaged as cpp_ethereum) has been removed; abandoned upstream."; # added 2020-11-30

cpp-ethereum was renamed to aleth quite a while back, we just never renamed it on our end - If someone comes looking for it now, they will likely be looking for aleth
