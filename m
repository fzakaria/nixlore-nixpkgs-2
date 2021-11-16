From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seexpr: 2.11 -> 3.0.1
Date: Tue, 16 Nov 2021 22:35:28 +0000
Message-ID: <146264.rc750716760@nixpkgs.nixlore.dev>
In-Reply-To: <146264.rc750669232@nixpkgs.nixlore.dev>
References: <146264@nixpkgs.nixlore.dev> <146264.rc750669232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146264#discussion_r750716760
X-GitHub-Login: Stunkymonkey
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

what about: https://wdas.github.io/SeExpr/
