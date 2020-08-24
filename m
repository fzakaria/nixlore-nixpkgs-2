From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Mon, 24 Aug 2020 16:52:30 +0000
Message-ID: <96131.rc475756172@nixpkgs.nixlore.dev>
In-Reply-To: <96131.patch.e73a0fab9d45@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.patch.e73a0fab9d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r475756172
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -1,10 +1,23 @@
> -{ stdenv, fetchurl, buildPackages }:
> +{ stdenv, fetchurl, fetchFromGitHub, buildPackages }:

Likewise, I think an override would be nicer here.
