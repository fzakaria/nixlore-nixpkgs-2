From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] A bunch of updates
Date: Mon, 12 Oct 2020 04:11:16 +0000
Message-ID: <100193.rc503029117@nixpkgs.nixlore.dev>
In-Reply-To: <100193.patch.69c14beb04f7@nixpkgs.nixlore.dev>
References: <100193@nixpkgs.nixlore.dev> <100193.patch.69c14beb04f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100193#discussion_r503029117
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pari/gp2c.nix b/pkgs/applications/science/math/pari/gp2c.nix
> @@ -19,9 +18,8 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description =  "A compiler to translate GP scripts to PARI programs";
> -    homepage    = "http://pari.math.u-bordeaux.fr/";
> -    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";

I think this downloadPage could also be kept then.
