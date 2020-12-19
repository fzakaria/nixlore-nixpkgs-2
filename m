From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Sat, 19 Dec 2020 21:32:14 +0000
Message-ID: <105615.rc546285505@nixpkgs.nixlore.dev>
In-Reply-To: <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r546285505
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagedoc.nix b/pkgs/applications/science/math/sage/sagedoc.nix
> @@ -47,13 +44,26 @@ stdenv.mkDerivation rec {
>      chmod -R 755 "$SAGE_DOC_SRC_OVERRIDE"
>    '';
>  
> +  postPatch = ''

Is postPatch the right place for this?
