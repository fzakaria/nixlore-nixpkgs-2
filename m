From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 4.9 -> 5.0
Date: Sun, 15 Aug 2021 20:05:22 +0000
Message-ID: <134262.rc689136927@nixpkgs.nixlore.dev>
In-Reply-To: <134262.patch.bc368ab7fd28@nixpkgs.nixlore.dev>
References: <134262@nixpkgs.nixlore.dev> <134262.patch.bc368ab7fd28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134262#discussion_r689136927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/entr/default.nix b/pkgs/tools/misc/entr/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://eradman.com/entrproject/code/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-4lak0vvkb2EyRggzukR+ZdfzW6nQsmXnxBUDl8xEBaI=";
> +    sha256 = "1fqyshn9i213h6hiy31xlm719f6vayskfna92kvbd2aykryvp1ra";
>    };
>  
>    patches = lib.optionals stdenv.isDarwin [

This needs to be removed now as it's included in 5.0.
