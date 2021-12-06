From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 06 Dec 2021 18:13:28 +0000
Message-ID: <138386.rc763254239@nixpkgs.nixlore.dev>
In-Reply-To: <138386.rc754381403@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.rc754381403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r763254239
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -76,22 +82,23 @@ let
> [...]
>    unwrapped = stdenv.mkDerivation rec {
>      name = "tsm-client-${version}-unwrapped";
> -    version = "8.1.8.0";
> +    version = "8.1.12.0";
>      src = fetchurl {
> -      url = "ftp://public.dhe.ibm.com/storage/tivoli-storage-management/maintenance/client/v8r1/Linux/LinuxX86_DEB/BA/v818/${version}-TIV-TSMBAC-LinuxX86_DEB.tar";
> -      sha256 = "0c1d0jm0i7qjd314nhj2vj8fs7sncm1x2n4d6dg4049jniyvjhpk";
> +      url = "https://public.dhe.ibm.com/storage/tivoli-storage-management/maintenance/client/v8r1/Linux/LinuxX86_DEB/BA/v8112/${version}-TIV-TSMBAC-LinuxX86_DEB.tar";

I failed with `replaceString`, but `splitString` is able to dissect the version number.
