From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Mon, 12 Jul 2021 03:53:18 +0000
Message-ID: <129904.rc667607205@nixpkgs.nixlore.dev>
In-Reply-To: <129904.rc667533411@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.rc667533411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667607205
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -1,27 +1,31 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "idutils-4.6";
> +  pname = "idutils";
> +  version = "4.6";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/idutils/${name}.tar.xz";
> +    url = "mirror://gnu/idutils/${pname}-${version}.tar.xz";

@SuperSandro2000  We were inserting these silly pname's for years and now you want to revert that one at a time.
