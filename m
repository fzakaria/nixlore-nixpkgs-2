From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 02 Apr 2022 17:45:53 +0000
Message-ID: <160246.rc841101482@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc837448647@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc837448647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r841101482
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

hm, this is going to be difficult since I got the links inside a shell script downloaded through the website. Do u think the internet archive has access to those links too?
