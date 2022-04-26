From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.12 -> 1.3.13
Date: Tue, 26 Apr 2022 04:13:51 +0000
Message-ID: <170256.rc858251451@nixpkgs.nixlore.dev>
In-Reply-To: <170256.rc858077828@nixpkgs.nixlore.dev>
References: <170256@nixpkgs.nixlore.dev> <170256.rc858077828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170256#discussion_r858251451
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix
> @@ -2,22 +2,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ibus-table-others";
> -  version = "1.3.12";
> +  version = "1.3.13";
>  
>    src = fetchurl {
>      url = "https://github.com/moebiuscurve/ibus-table-others/releases/download/${version}/${pname}-${version}.tar.gz";

In principle, the currently used URL is the official source tarball provided by upstream and should be preferred.  In practice, for this release the author ran automake before creating the official tarball.

    Only in 1.3.13/tables: .gitignore
    Only in 1.3.13/tables: emoji-table.txt.data
    Only in 1.3.13: .gitignore
    Only in ibus-table-others-1.3.13/emoji-src: Makefile.in
    Only in ibus-table-others-1.3.13/icons: Makefile.in
    Only in ibus-table-others-1.3.13/m4: Makefile.in
    Only in ibus-table-others-1.3.13/tables: Makefile.in
    Only in ibus-table-others-1.3.13: Makefile.in
    Only in ibus-table-others-1.3.13: aclocal.m4
    Only in ibus-table-others-1.3.13: configure
