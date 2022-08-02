From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: add darwin support
Date: Tue, 02 Aug 2022 09:40:51 +0000
Message-ID: <184293.rc935339521@nixpkgs.nixlore.dev>
In-Reply-To: <184293.rc935058733@nixpkgs.nixlore.dev>
References: <184293@nixpkgs.nixlore.dev> <184293.rc935058733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184293#discussion_r935339521
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -104,6 +107,8 @@ stdenv.mkDerivation rec {
>      # We are using a symlink that will be overridden during installation.
>      mkdir -p $out/lib
>      ln -s $PWD/src/libtracker-sparql/libtracker-sparql-3.0.so $out/lib/libtracker-sparql-3.0.so.0
> +  '' + lib.optionalString stdenv.isDarwin ''

Fixed.
