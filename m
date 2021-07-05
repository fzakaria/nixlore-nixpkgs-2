From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osl: 1.10.9 -> 1.11.14.2
Date: Mon, 05 Jul 2021 18:31:26 +0000
Message-ID: <129248.rc664083807@nixpkgs.nixlore.dev>
In-Reply-To: <129248.patch.205e17c60b74@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev> <129248.patch.205e17c60b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248#discussion_r664083807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/seexpr/default.nix b/pkgs/development/compilers/seexpr/default.nix
> @@ -1,22 +1,29 @@
> [...]
> -  buildInputs = [ libGLU libpng zlib qt4 pythonPackages.pyqt4 bison flex ];
> +
> +  buildInputs = [ libpng zlib boost bison flex ];
> +
>    meta = with lib; {
>      description = "Embeddable expression evaluation engine from Disney Animation";
> -    homepage = "https://www.disneyanimation.com/technology/seexpr.html";
> +    homepage = "http://wdas.github.io/SeExpr/";

```suggestion
    homepage = "https://wdas.github.io/SeExpr/";
```
