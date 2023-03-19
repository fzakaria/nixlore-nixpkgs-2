From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Sun, 19 Mar 2023 02:51:10 +0000
Message-ID: <198859.rc1141241430@nixpkgs.nixlore.dev>
In-Reply-To: <198859.rc1138453518@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev> <198859.rc1138453518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#discussion_r1141241430
X-GitHub-Login: mikepurvis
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

Maybe it would make more sense to just pull it directly from Debian's GitLab (https://salsa.debian.org/dpkg-team/dpkg), and if we need the Ubuntu patches, apply them here directly?
