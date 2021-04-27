From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mldonkey: 3.1.6 -> 3.1.7-2
Date: Tue, 27 Apr 2021 12:01:34 +0000
Message-ID: <120776.rc621140717@nixpkgs.nixlore.dev>
In-Reply-To: <120776.patch.ff766159a526@nixpkgs.nixlore.dev>
References: <120776@nixpkgs.nixlore.dev> <120776.patch.ff766159a526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120776#discussion_r621140717
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
> @@ -1,37 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mldonkey";
> +  version = "3.1.7-2";
>  
>    src = fetchurl {
> -    url = "https://github.com/ygrek/mldonkey/releases/download/release-3-1-6/mldonkey-3.1.6.tar.bz2";
> -    sha256 = "0g84islkj72ymp0zzppcj9n4r21h0vlghnq87hv2wg580mybadhv";
> +    url = "https://ygrek.org/p/release/mldonkey/mldonkey-${version}.tar.bz2";

Any reason why not use the github link? It is the same as far as I can tell...
https://github.com/ygrek/mldonkey/releases/download/release-3-1-7-2/mldonkey-3.1.7-2.tar.bz2
