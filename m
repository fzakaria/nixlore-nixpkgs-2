From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.2.0 -> 29.2.1
Date: Wed, 09 Jun 2021 17:23:52 +0000
Message-ID: <126341.rc648519139@nixpkgs.nixlore.dev>
In-Reply-To: <126341.rc648515249@nixpkgs.nixlore.dev>
References: <126341@nixpkgs.nixlore.dev> <126341.rc648515249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126341#discussion_r648519139
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -202,7 +201,6 @@ stdenv.mkDerivation rec {
>      done
>  
>      # Remove unneeded SDK data from installation
> -    # TODO: move to a separate output?
>      rm -rf $out/{include,share/idl,lib/palemoon-devel-${version}}

https://forum.palemoon.org/viewtopic.php?f=37&t=26796&p=214676#p214729

Upstream devs said it's of not much use to anyone and I should just remove it. Their prebuilt packages don't include it either.
