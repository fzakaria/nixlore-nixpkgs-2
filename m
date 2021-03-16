From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 16:17:46 +0000
Message-ID: <116302.rc595326547@nixpkgs.nixlore.dev>
In-Reply-To: <116302.rc594767834@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.rc594767834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r595326547
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildDunePackage, fetchurl, ctypes }:
> +
> +buildDunePackage rec {
> +  pname = "luv";
> +  version = "0.5.6";
> +  useDune2 = true;
> +
> +  src = fetchurl {

Never mind, I tried this out locally and tests take at least 12h or so if they ever terminate o_O
