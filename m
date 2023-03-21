From: "Jiehong" <Jiehong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: remove no-op and default compilation flags
Date: Tue, 21 Mar 2023 22:17:48 +0000
Message-ID: <222428.rc1144044210@nixpkgs.nixlore.dev>
In-Reply-To: <222428.patch.84aee5190289@nixpkgs.nixlore.dev>
References: <222428@nixpkgs.nixlore.dev> <222428.patch.84aee5190289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222428#discussion_r1144044210
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
>    env.NIX_CFLAGS_COMPILE = toString ([
>      "-DSQLITE_ENABLE_COLUMN_METADATA"
>      "-DSQLITE_ENABLE_DBSTAT_VTAB"
> -    "-DSQLITE_ENABLE_JSON1"

this is now a no-op, and is default (https://sqlite.org/compile.html)
