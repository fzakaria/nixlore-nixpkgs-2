From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftnet: 1.1.5 -> 1.3.0
Date: Fri, 08 Jan 2021 02:58:37 +0000
Message-ID: <107870.rc553714045@nixpkgs.nixlore.dev>
In-Reply-To: <107870.rc549790026@nixpkgs.nixlore.dev>
References: <107870@nixpkgs.nixlore.dev> <107870.rc549790026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107870#discussion_r553714045
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/driftnet/default.nix b/pkgs/tools/networking/driftnet/default.nix
> @@ -1,31 +1,60 @@
> [...]
> -    rev = "0ae4a91";
> -    sha256 = "1sagpx0mw68ggvqd9c3crjhghqmj7391mf2cb6cjw1cpd2hcddsj";
> +    rev = "v${version}";
> +    sha256 = "0kd22aqb25kf54jjv3ml8wy8xm7lmbf0xz1wfp31m08cbzsbizib";
>    };
>  
> -  meta = {
> +  patches = lib.optional stdenv.isDarwin (fetchpatch {

Ok.
