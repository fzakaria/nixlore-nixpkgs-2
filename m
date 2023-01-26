From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Thu, 26 Jan 2023 14:53:07 +0000
Message-ID: <210449.rc1087953007@nixpkgs.nixlore.dev>
In-Reply-To: <210449.r1271202507@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev> <210449.r1271202507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#discussion_r1087953007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pdisk/default.nix b/pkgs/tools/system/pdisk/default.nix
> @@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
>    version = "0.9";
>  
>    src = fetchzip {
> -    url = "https://opensource.apple.com/tarballs/pdisk/pdisk-${lib.versions.minor version}.tar.gz";
> -    sha256 = "sha256-+gBgnk/1juEHE0nXaz7laUaH7sxrX5SzsLGr0PHsdHs=";
> +    url = "https://github.com/apple-oss-distributions/pdisk/archive/refs/tags/pdisk-${lib.versions.minor version}.tar.gz";

and here
