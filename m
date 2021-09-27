From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashdb: 4.4-1.0.0 -> 5.0-1.1.2, fix build with bash 5.1
Date: Mon, 27 Sep 2021 00:38:30 +0000
Message-ID: <139579.rc716290376@nixpkgs.nixlore.dev>
In-Reply-To: <139579.patch.1ec717386d90@nixpkgs.nixlore.dev>
References: <139579@nixpkgs.nixlore.dev> <139579.patch.1ec717386d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139579#discussion_r716290376
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,14 +1,30 @@
> [...]
>    src = fetchurl {
>      url =  "mirror://sourceforge/bashdb/${pname}-${version}.tar.bz2";
> -    sha256 = "0p7i7bpzs6q1i7swnkr89kxqgzr146xw8d2acmqwqbslzm9dqlml";
> +    sha256 = "sha256-MBdtKtKMWwCy4tIcXqGu+PuvQKj52fcjxnxgUx87czA=";
>    };
>  
> +  patches = [
> +    # Enable building with bash 5.1/5.2

just a nit, feel free to ignore. it seems that you are talking about bash 5.2 . Which doesn't exist I think.
