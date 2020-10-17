From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove periods from the end of package descriptions
Date: Sat, 17 Oct 2020 15:16:05 +0000
Message-ID: <97835.rc506952909@nixpkgs.nixlore.dev>
In-Reply-To: <97835.patch.c1cbbba1575e@nixpkgs.nixlore.dev>
References: <97835@nixpkgs.nixlore.dev> <97835.patch.c1cbbba1575e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97835#discussion_r506952909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
> @@ -22,14 +22,14 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/doc/bliss $out/lib $out/include/bliss
> -    mv bliss $out/bin 
> +    mv bliss $out/bin

oh, the rebuild is due to whitespace, for the check.
