From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webalizer: 2.23-05 -> 2.23.08
Date: Wed, 07 Jun 2023 09:52:12 +0000
Message-ID: <233456.rc1221294143@nixpkgs.nixlore.dev>
In-Reply-To: <233456.rc1209220793@nixpkgs.nixlore.dev>
References: <233456@nixpkgs.nixlore.dev> <233456.rc1209220793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233456#discussion_r1221294143
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/webalizer/default.nix b/pkgs/tools/networking/webalizer/default.nix
> @@ -2,24 +2,26 @@
> [...]
>    pname = "webalizer";
> -  version = "2.23-05";
> +  version = "2.23.08";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.mrunix.net/pub/webalizer/webalizer-${version}-src.tar.bz2";
> -    sha256 = "0nl88y57a7gawfragj3viiigfkh5sgivfb4n0k89wzcjw278pj5g";
> +    url = "http://ftp.debian.org/debian/pool/main/w/webalizer/webalizer_${version}.orig.tar.gz";

Thanks for clarifying that. Maybe also add a note to the source about the original FTP being unreachable?
