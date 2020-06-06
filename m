From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: enable more features
Date: Sat, 06 Jun 2020 12:13:10 +0000
Message-ID: <89639.rc436264007@nixpkgs.nixlore.dev>
In-Reply-To: <89639.rc436263603@nixpkgs.nixlore.dev>
References: <89639@nixpkgs.nixlore.dev> <89639.rc436263603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89639#discussion_r436264007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, python3, ncurses, lib, autoreconfHook }:

I meant, I maybe used it before in the expression and removed it later during refactoring. Drop it now.
