From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotherside: init at 0.9.0
Date: Sun, 02 Oct 2022 08:56:11 +0000
Message-ID: <193979.rc985204634@nixpkgs.nixlore.dev>
In-Reply-To: <193979.patch.2c755a669cc7@nixpkgs.nixlore.dev>
References: <193979@nixpkgs.nixlore.dev> <193979.patch.2c755a669cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193979#discussion_r985204634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dotherside/default.nix b/pkgs/development/libraries/dotherside/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildInputs = [ qtbase qtquickcontrols2 ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ]; 
> +
> +  meta = with lib; {
> +    description = "A C language library for creating bindings for the Qt QML language";
> +    homepage = "https://filcuc.github.io/dotherside";
> +    license = licenses.lgpl3;

License seems to be [`LGPLv3+`](https://github.com/filcuc/dotherside/blob/master/lib/src/DOtherSideTypesCpp.cpp#L7-L9)

```suggestion
    license = licenses.lgpl3Plus;
```
