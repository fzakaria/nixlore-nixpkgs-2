From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Thu, 16 Mar 2023 11:34:25 +0000
Message-ID: <198859.rc1138511930@nixpkgs.nixlore.dev>
In-Reply-To: <198859.rc1138453518@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev> <198859.rc1138453518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#discussion_r1138511930
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -1,20 +1,21 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "dpkg";
> -  version = "1.21.1ubuntu2.1";
> +  version = "1.21.19ubuntu2";
>  
>    src = fetchurl {
>      url = "mirror://ubuntu/pool/main/d/dpkg/dpkg_${version}.tar.xz";

Not sure if there is a better link, I will check. If cannot find something more stable I will add a web.archive.org link as fallback.
