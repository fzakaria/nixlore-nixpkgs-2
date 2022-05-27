From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Fri, 27 May 2022 00:13:36 +0000
Message-ID: <174634.rc883178185@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r883178185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qjson/default.nix b/pkgs/development/libraries/qjson/default.nix
> @@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ qtbase ];
> +  dontWrapQtApps = true;
>  
>    meta = with lib; {
>      description = "Lightweight data-interchange format";
>      homepage = "http://qjson.sourceforge.net/";
>      license = licenses.lgpl21;
> -    inherit (qt4.meta) platforms;

Maybe platforms unix or linux instead?
