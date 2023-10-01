From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 5.3 -> 5.4
Date: Sun, 01 Oct 2023 00:51:08 +0000
Message-ID: <257227.rc1342024434@nixpkgs.nixlore.dev>
In-Reply-To: <257227.patch.1ff75ec5120a@nixpkgs.nixlore.dev>
References: <257227@nixpkgs.nixlore.dev> <257227.patch.1ff75ec5120a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257227#discussion_r1342024434
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -26,12 +27,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gnucash";
> -  version = "5.3";
> +  version = "5.4";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}.tar.bz2";

404 🤔
