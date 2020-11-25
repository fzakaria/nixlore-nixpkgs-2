From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Wed, 25 Nov 2020 03:06:59 +0000
Message-ID: <104662.rc530078820@nixpkgs.nixlore.dev>
In-Reply-To: <104662@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r530078820
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,11 +1,12 @@
>  { stdenv, fetchFromGitLab, fetchpatch }:
>  
> -stdenv.mkDerivation {
> -  name = "aacgain-1.9.0";
> +stdenv.mkDerivation rec {

I'm a big :-1: on introducing more scopes (`rec`) just to avoid some tiny repetition.
