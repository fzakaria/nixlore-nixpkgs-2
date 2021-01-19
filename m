From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: remove trailing spaces
Date: Tue, 19 Jan 2021 07:14:14 +0000
Message-ID: <109911.rc559956189@nixpkgs.nixlore.dev>
In-Reply-To: <109911.patch.b0f270ebb2ec@nixpkgs.nixlore.dev>
References: <109911@nixpkgs.nixlore.dev> <109911.patch.b0f270ebb2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109911#discussion_r559956189
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -1445,7 +1445,7 @@ self: {
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         broken = true;
> -     }) {inherit (pkgs) db; inherit (pkgs) dbxml;

This file is generated automatically and would have to be fixed in https://github.com/NixOS/cabal2nix
