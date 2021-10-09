From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 19:31:31 +0000
Message-ID: <140921.rc725527342@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725461848@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725461848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725527342
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +{ stdenv, lib, fetchurl, makeDesktopItem, makeWrapper, electron, libsecret }:
>  
>  let
>    pname = "tutanota-desktop";
>    version = "3.88.4";
> -  name = "tutanota-desktop-${version}";
> +
> +in stdenv.mkDerivation rec {

Removed the `let ... in` instead. Going to resolve this one.
