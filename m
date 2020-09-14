From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.7.0.29 -> 1.8
Date: Mon, 14 Sep 2020 17:31:09 +0000
Message-ID: <97983.rc488105150@nixpkgs.nixlore.dev>
In-Reply-To: <97983.patch.26c23c01a631@nixpkgs.nixlore.dev>
References: <97983@nixpkgs.nixlore.dev> <97983.patch.26c23c01a631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97983#discussion_r488105150
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -13,16 +13,18 @@
> [...]
>  , zlib
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "rgp";
> -  version = "1.7.0.29";
> +  version = "1.8";
> +  buildNum = "2020-09-11-26";

Could you make this a `let` binding? Helps keeping the environment build environment clean.
