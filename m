From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.9 -> 1.11, add me as maintainer
Date: Tue, 09 Feb 2021 00:02:03 +0000
Message-ID: <97142.rc572463317@nixpkgs.nixlore.dev>
In-Reply-To: <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
References: <97142@nixpkgs.nixlore.dev> <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97142#discussion_r572463317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -20,28 +20,16 @@ assert gtkSupport -> glib != null && gtk3 != null;
> [...]
> -    sha256 = "1zz2zvikvfibxnk1va3kgzs7djsmiqy7bmk8y01vbsf54ryjb3zh";
> +    sha256 = "0mr38g7kfn3p050hd3hckbcz2yd3za6dwl1c26x2kjf7vnsi3vcy";
>    };
>  
> -  patches = [
> -    ./fix-gcc8-build.patch
> -    # Fixes build with exiv2 0.27
> -    (fetchpatch {

Please remove fetchpatch from inputs.
