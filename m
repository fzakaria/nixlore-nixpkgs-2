From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.12 -> 1.3.13
Date: Tue, 26 Apr 2022 11:47:15 +0000
Message-ID: <170256.rc858616121@nixpkgs.nixlore.dev>
In-Reply-To: <170256.rc858077828@nixpkgs.nixlore.dev>
References: <170256@nixpkgs.nixlore.dev> <170256.rc858077828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170256#discussion_r858616121
X-GitHub-Login: SuperSandro2000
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

and ``emoji-table.txt.data``. If we would apply any patches we would need to run autoconf. I would prefer using the github source code.
