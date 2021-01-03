From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 02:28:29 +0000
Message-ID: <108261.rc550945998@nixpkgs.nixlore.dev>
In-Reply-To: <108261.rc550944133@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev> <108261.rc550944133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#discussion_r550945998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dialog/default.nix b/pkgs/development/tools/misc/dialog/default.nix
> @@ -1,4 +1,5 @@
> -{ stdenv, fetchurl, ncurses
> +{ stdenv, fetchurl
> +, ncurses

I would also change it to one per line for everything or everywhere multiple inputs per line but this minor.
