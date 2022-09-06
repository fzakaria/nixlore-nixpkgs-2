From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 600 -> 608
Date: Tue, 06 Sep 2022 10:59:40 +0000
Message-ID: <189974.rc963568881@nixpkgs.nixlore.dev>
In-Reply-To: <189974.rc963526581@nixpkgs.nixlore.dev>
References: <189974@nixpkgs.nixlore.dev> <189974.rc963526581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189974#discussion_r963568881
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "less";
> -  version = "600";
> +  version = "608";
>  
>    src = fetchurl {
>      url = "https://www.greenwoodsoftware.com/less/less-${version}.tar.gz";
> -    sha256 = "sha256-ZjPWqis8xxevssIFd4x8QsRiD2Ox1oLz0SyYrwvnTSA=";
> +    sha256 = "1i75fgbmjl0i1q67f4322xmn1ablim4j15xv95cq27bcvs7fni4n";

oh, ffs. I think nix-prefetch-url removes the gzip layer.

it's served with `Content-Type: application/x-gzip` and `Content-Encoding: gzip`, though, so really that's not incorrect behaviour...
