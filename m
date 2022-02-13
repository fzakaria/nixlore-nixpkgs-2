From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Sun, 13 Feb 2022 14:38:07 +0000
Message-ID: <140147.rc805344273@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc802857800@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc802857800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r805344273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1182,7 +1182,7 @@ mapAliases ({
>      ocamlPackages_latest;
>  
>    mumble_git = pkgs.mumble; # added 2019-08-01
> -  murmur_git = pkgs.murmur; # added 2019-08-01
> +  mumble-server_git = pkgs.mumble-server; # added 2019-08-01

Shouldn't we instead deprecrate the alias with a throw?
