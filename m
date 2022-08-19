From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.64 -> 5.65
Date: Fri, 19 Aug 2022 06:26:51 +0000
Message-ID: <187143.rc949840724@nixpkgs.nixlore.dev>
In-Reply-To: <187143.rc949552051@nixpkgs.nixlore.dev>
References: <187143@nixpkgs.nixlore.dev> <187143.rc949552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187143#discussion_r949840724
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -50,17 +50,6 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" "test" ];
>  
> -  patches = [
> -    # https://github.com/bluez/bluez/commit/0905a06410d4a5189f0be81e25eb3c3e8a2199c5
> -    # which fixes https://github.com/bluez/bluez/issues/329
> -    # and is already merged upstream and not yet in a release.
> -    (fetchpatch {

Apologies for that. Here you go -> https://github.com/NixOS/nixpkgs/pull/187392
