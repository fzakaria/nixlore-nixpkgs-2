From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Wed, 27 Jan 2021 00:31:56 +0000
Message-ID: <110831.rc564933915@nixpkgs.nixlore.dev>
In-Reply-To: <110831.rc564314283@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.rc564314283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r564933915
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkgconfig }:
> +
> +stdenv.mkDerivation {
> +  pname = "byrd";
> +  version = "git-20200312";

it's actually 1.3.2 (as indicated on github)
