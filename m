From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 02:03:43 +0000
Message-ID: <108261.rc550944133@nixpkgs.nixlore.dev>
In-Reply-To: <108261.patch.5ccb5d4ca38a@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev> <108261.patch.5ccb5d4ca38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#discussion_r550944133
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dialog/default.nix b/pkgs/development/tools/misc/dialog/default.nix
> @@ -1,4 +1,5 @@
> -{ stdenv, fetchurl, ncurses
> +{ stdenv, fetchurl
> +, ncurses

As you're splitting the import into multiple lines, it is better to do it for all of them.
