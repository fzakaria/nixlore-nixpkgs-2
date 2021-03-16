From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 16:41:04 +0000
Message-ID: <116302.rc595350584@nixpkgs.nixlore.dev>
In-Reply-To: <116302.rc594765048@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.rc594765048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r595350584
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    pname = "neko";
> -  version = "2.2.0";
> +  version = "v2-3-0";
>  
>    src = fetchurl {
> -    url = "https://nekovm.org/media/neko-${version}-src.tar.gz";
> -    sha256 = "1qv47zaa0vzhjlq5wb71627n7dbsxpc1gqpg0hsngjxnbnh1q46g";
> +    url = "https://github.com/HaxeFoundation/neko/archive/${version}.tar.gz";

Agreed, `fetchurl` is not appropriate here, good catch.
