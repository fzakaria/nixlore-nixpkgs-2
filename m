From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 02:19:57 +0000
Message-ID: <108261.rc550945356@nixpkgs.nixlore.dev>
In-Reply-To: <108261.rc550944133@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev> <108261.rc550944133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#discussion_r550945356
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dialog/default.nix b/pkgs/development/tools/misc/dialog/default.nix
> @@ -1,4 +1,5 @@
> -{ stdenv, fetchurl, ncurses
> +{ stdenv, fetchurl
> +, ncurses

stdenv and fetchurl rarely change, they are mainly used for downloading and some general utilities.

The other lines are the real dependencies, and they are more likely to be added or removed. This way, it makes the commits clearer.
