From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix invalid gentoo/distfiles urls
Date: Thu, 28 Sep 2023 14:51:33 +0000
Message-ID: <257808.rc1340281289@nixpkgs.nixlore.dev>
In-Reply-To: <257808.rc1340137312@nixpkgs.nixlore.dev>
References: <257808@nixpkgs.nixlore.dev> <257808.rc1340137312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257808#discussion_r1340281289
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.10";
>  
>    src = fetchurl {
> -    url = "mirror://gentoo/distfiles/${pname}-${version}.tar.xz";
> +    url = "mirror://gentoo/distfiles/e8/${pname}-${version}.tar.xz";

I don't know how to count that, but I see that `ofborg` added labels a few hours ago.  Should we trigger it to get updated estimates?
