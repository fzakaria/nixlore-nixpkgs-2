From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: improve expression
Date: Sat, 20 Mar 2021 15:07:41 +0000
Message-ID: <117033.rc598122374@nixpkgs.nixlore.dev>
In-Reply-To: <117033.patch.9cc4074f5264@nixpkgs.nixlore.dev>
References: <117033@nixpkgs.nixlore.dev> <117033.patch.9cc4074f5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117033#discussion_r598122374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
> @@ -17,24 +18,26 @@ stdenv.mkDerivation rec {
> [...]
>      make install-links prefix="$out"
> -  '' else "");
> +  '';
>  
>    meta = with lib; {
>      description = "Convert between any document format supported by LibreOffice/OpenOffice";
>      homepage = "http://dag.wieers.com/home-made/unoconv/";
>      license = licenses.gpl2;

Is this gpl2Only or gpl2Plus?
