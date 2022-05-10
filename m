From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.6 -> 31.0.0
Date: Tue, 10 May 2022 20:49:06 +0000
Message-ID: <172384.rc869667997@nixpkgs.nixlore.dev>
In-Reply-To: <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
References: <172384@nixpkgs.nixlore.dev> <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172384#discussion_r869667997
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -155,7 +152,7 @@ stdenv.mkDerivation rec {
>  
>      # Remove unneeded SDK data from installation
>      # https://forum.palemoon.org/viewtopic.php?f=37&t=26796&p=214676#p214729
> -    rm -rf $out/{include,share/idl,lib/palemoon-devel-${version}}
> +    rm -r $out/{include,share/idl,lib/palemoon-devel-${version}}

This was temporarily not a problem anymore during the short lifespan of v30, but it seems to have resurfaced with v31. Should prolly tip the devs off to this back-and-forth, I don't have the time rn though.
