From: "iamdenchik" <iamdenchik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: update src hash
Date: Wed, 09 Dec 2020 05:32:08 +0000
Message-ID: <106164.c741538260@nixpkgs.nixlore.dev>
In-Reply-To: <106164@nixpkgs.nixlore.dev>
References: <106164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106164#issuecomment-741538260
X-GitHub-Login: iamdenchik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> index 4b740a943c0..370b58709b0 100644
> --- a/pkgs/applications/misc/ipmiview/default.nix
> +++ b/pkgs/applications/misc/ipmiview/default.nix
> @@ -13,12 +13,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "IPMIView";
> -  version = "2.17.0";
> -  buildVersion = "200505";
> +  version = "2.18.0";
> +  buildVersion = "201007";
>  
>    src = fetchurl {
>      url = "https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";
> -    sha256 = "1k2cjpq73j2d4vnjj7q9b38pbccjmls1qp1zy2vb1iv2yh2d76z6";
> +    sha256 = "10cv63yhh81gjxahsg4y3zp4mjivc217m4z1vcpwvvnds46c65h8";
>    };
> ```
> 
> The above diff fixes the download issue for me. Unfortunately patchelf failse. May need another approach like presetting `LD_LIBRARY_PATH`

me close this task and open for update to the version 2.18.0 ?
