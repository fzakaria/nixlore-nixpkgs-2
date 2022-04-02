From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 02 Apr 2022 17:51:06 +0000
Message-ID: <160246.rc841101930@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc837448647@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc837448647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r841101930
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, fetchurl }:
> +
> +let
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://videomap.it/script/dms-ubuntu-x64";

A solution the guys from AUR used were to store those binaries in a cloud storage provider, but I dont think this should be our solution.
