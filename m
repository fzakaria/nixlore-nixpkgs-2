From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Wed, 14 Apr 2021 07:13:47 +0000
Message-ID: <119319.rc612994230@nixpkgs.nixlore.dev>
In-Reply-To: <119319.rc612382715@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev> <119319.rc612382715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#discussion_r612994230
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,121 @@
> +{ light ? null, pkgs, stdenv, lib, fetchurl, fetchFromGitHub, callPackage
> +, nodejs ? pkgs.nodejs-14_x

Then you can remove `light ? null, pkgs`.
