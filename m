From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.2.0 -> 29.2.1
Date: Thu, 10 Jun 2021 04:39:51 +0000
Message-ID: <126341.rc648843595@nixpkgs.nixlore.dev>
In-Reply-To: <126341.rc648515249@nixpkgs.nixlore.dev>
References: <126341@nixpkgs.nixlore.dev> <126341.rc648515249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126341#discussion_r648843595
X-GitHub-Login: AndersonTorres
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

@OPNA2608 what do you think to add this info as a small comment?
