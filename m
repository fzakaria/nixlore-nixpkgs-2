From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: 1.5.0 -> 1.7.0
Date: Tue, 27 Apr 2021 11:34:23 +0000
Message-ID: <120652.rc621122437@nixpkgs.nixlore.dev>
In-Reply-To: <120652.patch.873d22fc8965@nixpkgs.nixlore.dev>
References: <120652@nixpkgs.nixlore.dev> <120652.patch.873d22fc8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120652#discussion_r621122437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
> @@ -7,30 +8,45 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "libfido2";
> -  version = "1.5.0";
> +  version = "1.7.0";
>    src = fetchurl {
>      url = "https://developers.yubico.com/${pname}/Releases/${pname}-${version}.tar.gz";

Any reason why we are not fetching from https://github.com/Yubico/libfido2/releases/tag/1.7.0 ?
