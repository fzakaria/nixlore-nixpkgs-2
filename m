From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nethack:_3.6.6_=E2=86=92_3.6.7?=
Date: Sat, 18 Feb 2023 13:41:26 +0000
Message-ID: <216959.rc1111030818@nixpkgs.nixlore.dev>
In-Reply-To: <216959.patch.381cc6132f39@nixpkgs.nixlore.dev>
References: <216959@nixpkgs.nixlore.dev> <216959.patch.381cc6132f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216959#discussion_r1111030818
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
> @@ -19,23 +19,14 @@ let
> [...]
>  in stdenv.mkDerivation rec {
> -  version = "3.6.6";
> +  version = "3.6.7";
>    pname = if x11Mode then "nethack-x11"
>           else if qtMode then "nethack-qt"
>           else "nethack";
>  
> -  patches = [

Seemed to build fine without the patch
