From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: use fetchzip, for consistent hashes
Date: Wed, 02 Aug 2023 01:27:33 +0000
Message-ID: <246584.rc1281288724@nixpkgs.nixlore.dev>
In-Reply-To: <246584.patch.c89298b854db@nixpkgs.nixlore.dev>
References: <246584@nixpkgs.nixlore.dev> <246584.patch.c89298b854db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246584#discussion_r1281288724
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>    pname = "confy";
>    version = "0.7.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {
>      url = "https://git.sr.ht/~fabrixxm/confy/archive/${version}.tar.gz";

We have "native" support for `fetchFromSourcehut`...
