From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nethack:_3.6.6_=E2=86=92_3.6.7?=
Date: Sat, 18 Feb 2023 14:19:15 +0000
Message-ID: <216959.rc1111042163@nixpkgs.nixlore.dev>
In-Reply-To: <216959.patch.381cc6132f39@nixpkgs.nixlore.dev>
References: <216959@nixpkgs.nixlore.dev> <216959.patch.381cc6132f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216959#discussion_r1111042163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
> @@ -19,23 +19,14 @@ let
> [...]
> +  version = "3.6.7";
>    pname = if x11Mode then "nethack-x11"
>           else if qtMode then "nethack-qt"
>           else "nethack";
>  
> -  patches = [
> -    # Don't unset `__warn_unused_result__`, breaks on glibc-2.34
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
