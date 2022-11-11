From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Hubot and Mona GitHub fonts
Date: Fri, 11 Nov 2022 21:11:14 +0000
Message-ID: <200758.rc1020560933@nixpkgs.nixlore.dev>
In-Reply-To: <200758.rc1020555709@nixpkgs.nixlore.dev>
References: <200758@nixpkgs.nixlore.dev> <200758.rc1020555709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200758#discussion_r1020560933
X-GitHub-Login: drupol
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

I took some example from Inconsolata: https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/inconsolata/default.nix
