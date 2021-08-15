From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: 2.0.20 -> 2.0.23
Date: Sun, 15 Aug 2021 00:19:38 +0000
Message-ID: <133910.rc689007944@nixpkgs.nixlore.dev>
In-Reply-To: <133910.rc689005987@nixpkgs.nixlore.dev>
References: <133910@nixpkgs.nixlore.dev> <133910.rc689005987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133910#discussion_r689007944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/xlog/default.nix b/pkgs/applications/radio/xlog/default.nix
> @@ -1,11 +1,11 @@
>  { lib, stdenv, fetchurl, glib, gtk2, pkg-config, hamlib }:
>  stdenv.mkDerivation rec {
>    pname = "xlog";
> -  version = "2.0.20";
> +  version = "2.0.23";
>  
>    src = fetchurl {
>      url = "https://download.savannah.gnu.org/releases/xlog/${pname}-${version}.tar.gz";

what do you mean?
that style of version is used everywhere https://repology.org/project/xlog/versions
