From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Sat, 19 Dec 2020 17:16:43 +0000
Message-ID: <90282.rc546261250@nixpkgs.nixlore.dev>
In-Reply-To: <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r546261250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, fetchzip, makeWrapper, runCommandNoCC, makeDesktopItem
> -, xonotic-data

The intention of this was to make the data derivation overridable, but I'm not sure if that worked before your changes because I added a 'rec' below.
