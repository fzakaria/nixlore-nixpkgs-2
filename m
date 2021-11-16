From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seexpr: 2.11 -> 3.0.1
Date: Tue, 16 Nov 2021 21:17:59 +0000
Message-ID: <146264.rc750669232@nixpkgs.nixlore.dev>
In-Reply-To: <146264.patch.ba5628c2ab92@nixpkgs.nixlore.dev>
References: <146264@nixpkgs.nixlore.dev> <146264.patch.ba5628c2ab92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146264#discussion_r750669232
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/seexpr/default.nix b/pkgs/development/compilers/seexpr/default.nix
> @@ -1,19 +1,30 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ libGLU libpng zlib qt4 python2Packages.pyqt4 bison flex ];
> +  buildInputs = [ libGLU libpng zlib qt4 python3Packages.pyqt4 python3Packages.boost bison flex ];
> +
>    meta = with lib; {
>      description = "Embeddable expression evaluation engine from Disney Animation";
>      homepage = "https://www.disneyanimation.com/technology/seexpr.html";

This 404s. Could do with updating.
