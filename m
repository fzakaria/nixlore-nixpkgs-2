From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Sat, 12 Sep 2020 08:54:42 +0000
Message-ID: <96131.rc487387449@nixpkgs.nixlore.dev>
In-Reply-To: <96131.rc475756172@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.rc475756172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r487387449
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -1,10 +1,23 @@
> -{ stdenv, fetchurl, buildPackages }:
> +{ stdenv, fetchurl, fetchFromGitHub, buildPackages }:

It could go in a separate file, taking "regular" newlib as an arg and overriding it, then put into place like here: https://github.com/NixOS/nixpkgs/blob/04cea8b44a65a9cbb515b5d1996ccbe80088a84a/pkgs/top-level/all-packages.nix#L12495-L12513
