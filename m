From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.2.0 -> 29.2.1
Date: Wed, 09 Jun 2021 17:18:17 +0000
Message-ID: <126341.rc648515249@nixpkgs.nixlore.dev>
In-Reply-To: <126341.patch.dc30d972bbac@nixpkgs.nixlore.dev>
References: <126341@nixpkgs.nixlore.dev> <126341.patch.dc30d972bbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126341#discussion_r648515249
X-GitHub-Login: jonringer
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

should this go into a "dev" output?
