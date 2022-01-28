From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Fri, 28 Jan 2022 13:06:47 +0000
Message-ID: <140147.rc794487552@nixpkgs.nixlore.dev>
In-Reply-To: <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r794487552
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1140,7 +1140,7 @@ mapAliases ({
>      ocamlPackages_latest;
>  
>    mumble_git = pkgs.mumble; # added 2019-08-01
> -  murmur_git = pkgs.murmur; # added 2019-08-01
> +  mumble-server_git = pkgs.mumble-server; # added 2019-08-01

not sure this makes sense
