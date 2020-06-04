From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: updates
Date: Thu, 04 Jun 2020 08:15:54 +0000
Message-ID: <89438.rc435073713@nixpkgs.nixlore.dev>
In-Reply-To: <89438.patch.785cdcddd7b8@nixpkgs.nixlore.dev>
References: <89438@nixpkgs.nixlore.dev> <89438.patch.785cdcddd7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89438#discussion_r435073713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -14,7 +14,7 @@ in stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://mozilla/security/nss/releases/NSS_${underscoreVersion}_RTM/src/${pname}-${version}.tar.gz";
> -    sha256 = "0q8m9jf6zgkbhx71myjb7y0gcl5ib3gj6qkl9yvdqpd6vl6fn2ha";
> +    sha256 = "sha256-vMgawzrrTsrRgtwh400sl7zBSP17nnb4W+u4kkBakng=";

Please, don't use SRI hashes in official nixpkgs yet.  See #89275.
