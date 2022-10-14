From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvorbis: Remove flags not recognized by clang
Date: Fri, 14 Oct 2022 17:26:06 +0000
Message-ID: <195968.rc995979851@nixpkgs.nixlore.dev>
In-Reply-To: <195968.patch.84f8cd27ad0c@nixpkgs.nixlore.dev>
References: <195968@nixpkgs.nixlore.dev> <195968.patch.84f8cd27ad0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195968#discussion_r995979851
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
> @@ -5,7 +5,8 @@ stdenv.mkDerivation rec {
>    version = "1.3.7";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/vorbis/${pname}-${version}.tar.xz";
> +    url =
> +      "http://downloads.xiph.org/releases/vorbis/${pname}-${version}.tar.xz";

Revert this formatting change, but might as well update the url to `https` while you're at it.
