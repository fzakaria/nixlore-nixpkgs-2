From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Cleanup compression
Date: Wed, 21 Jul 2021 23:05:17 +0000
Message-ID: <130928.rc674400969@nixpkgs.nixlore.dev>
In-Reply-To: <130928.rc674397720@nixpkgs.nixlore.dev>
References: <130928@nixpkgs.nixlore.dev> <130928.rc674397720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130928#discussion_r674400969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/kzipmix/default.nix b/pkgs/tools/compression/kzipmix/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "kzipmix-20091108";
> +stdenv.mkDerivation rec {
> +  pname = "kzipmix";
> +  version = "20091108";
>  
>    src = fetchurl {
> -    url = "http://static.jonof.id.au/dl/kenutils/kzipmix-20091108-linux.tar.gz";
> +    url = "http://static.jonof.id.au/dl/kenutils/kzipmix-${version}-linux.tar.gz";

because I did not want to update packages but the 2009 version is no longer available.
