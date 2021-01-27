From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Wed, 27 Jan 2021 22:11:09 +0000
Message-ID: <110831.rc565672783@nixpkgs.nixlore.dev>
In-Reply-To: <110831.rc565430358@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.rc565430358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r565672783
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkg-config }:

This is new. I've always used stdenv.lib; when was this change introduced?
