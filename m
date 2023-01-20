From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: 1.1.3 -> 1.1.4
Date: Fri, 20 Jan 2023 00:06:16 +0000
Message-ID: <208739.rc1081991673@nixpkgs.nixlore.dev>
In-Reply-To: <208739.rc1071298804@nixpkgs.nixlore.dev>
References: <208739@nixpkgs.nixlore.dev> <208739.rc1071298804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208739#discussion_r1081991673
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gsmartcontrol/default.nix b/pkgs/tools/misc/gsmartcontrol/default.nix
> @@ -1,18 +1,22 @@
> [...]
> -  version="1.1.3";
> +  version="1.1.4";
>    pname = "gsmartcontrol";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/gsmartcontrol/gsmartcontrol-${version}.tar.bz2";
> -    sha256 = "1a8j7dkml9zvgpk83xcdajfz7g6mmpmm5k86dl5sjc24zb7n4kxn";
> +    url = "https://github.com/ashaduri/gsmartcontrol/releases/download/v${version}/gsmartcontrol-${version}.tar.bz2";

Yes, you're correct. For some reason tar.gz on the release page doesn't contain autoconf files, but tar.gz2 archive has them inside.
