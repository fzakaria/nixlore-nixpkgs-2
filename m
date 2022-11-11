From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Hubot and Mona GitHub fonts
Date: Fri, 11 Nov 2022 21:01:07 +0000
Message-ID: <200758.rc1020555709@nixpkgs.nixlore.dev>
In-Reply-To: <200758.patch.eab9b5f7a1d0@nixpkgs.nixlore.dev>
References: <200758@nixpkgs.nixlore.dev> <200758.patch.eab9b5f7a1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200758#discussion_r1020555709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/hubot-sans/default.nix b/pkgs/data/fonts/hubot-sans/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hubot-sans";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {

I believe the procedure to install fonts is a bit different, but I need to look at the other expressions.
