From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webalizer: 2.23-05 -> 2.23.08
Date: Fri, 09 Jun 2023 19:38:17 +0000
Message-ID: <233456.rc1224694029@nixpkgs.nixlore.dev>
In-Reply-To: <233456.rc1209220793@nixpkgs.nixlore.dev>
References: <233456@nixpkgs.nixlore.dev> <233456.rc1209220793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233456#discussion_r1224694029
X-GitHub-Login: SuperSandro2000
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

```suggestion
    url = "https://ftp.debian.org/debian/pool/main/w/webalizer/webalizer_${version}.orig.tar.gz";
```
