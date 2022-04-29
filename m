From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.12 -> 1.3.13
Date: Fri, 29 Apr 2022 06:51:39 +0000
Message-ID: <170256.rc861500435@nixpkgs.nixlore.dev>
In-Reply-To: <170256.rc858077828@nixpkgs.nixlore.dev>
References: <170256@nixpkgs.nixlore.dev> <170256.rc858077828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170256#discussion_r861500435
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

`emoji-table.txt.data` doesn't seem to belong in `tables/` for any reason, but `emoji-src/`, plus we don't patch this package and it has been stable for over a decade.  I am not convinced that the official source tarball upstream provide should not be preferred.
