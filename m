From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: 4835 -> 4837 (fix build)
Date: Fri, 31 Dec 2021 12:58:33 +0000
Message-ID: <152446.rc777000659@nixpkgs.nixlore.dev>
In-Reply-To: <152446.rc776325791@nixpkgs.nixlore.dev>
References: <152446@nixpkgs.nixlore.dev> <152446.rc776325791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152446#discussion_r777000659
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -14,11 +14,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "mkgmap";
> -  version = "4835";
> +  version = "4837";
>  
>    src = fetchurl {
>      url = "https://www.mkgmap.org.uk/download/mkgmap-r${version}-src.tar.gz";

Yes, I'll do with next update.
