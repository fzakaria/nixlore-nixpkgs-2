From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Sat, 18 Mar 2023 10:44:52 +0000
Message-ID: <198859.rc1140992168@nixpkgs.nixlore.dev>
In-Reply-To: <198859.rc1138453518@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev> <198859.rc1138453518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#discussion_r1140992168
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

The Git repository is now used as the source, it should avoid the disappearing source tarball issue.
