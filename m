From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 06 Sep 2021 23:40:11 +0000
Message-ID: <136924.rc703095688@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc703080246@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc703080246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r703095688
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,68 +1,93 @@
> -{ lib, fetchdarcs, python2Packages, libvncserver, zlib
> -, gnutls, libvpx, makeDesktopItem, mkDerivationWith }:
> -
> -mkDerivationWith python2Packages.buildPythonApplication rec {
> +{ lib, python37Packages, libvncserver, xorg, makeDesktopItem

Thanks. I ended up bumping up to `python3`, but I will use the interpreter instead of the packages alias.
