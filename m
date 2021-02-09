From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.9 -> 1.11, add me as maintainer
Date: Tue, 09 Feb 2021 00:02:30 +0000
Message-ID: <97142.rc572463513@nixpkgs.nixlore.dev>
In-Reply-To: <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
References: <97142@nixpkgs.nixlore.dev> <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97142#discussion_r572463513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -105,9 +92,9 @@ stdenv.mkDerivation rec {
>           additional MIME types are detected.
>        '';
>  
> -    license = stdenv.lib.licenses.gpl2Plus;
> +    license = stdenv.lib.licenses.gpl3Plus;
>  
> -    maintainers = [ ];
> +    maintainers = [ stdenv.lib.maintainers.jorsn ];

```suggestion
    maintainers = [ maintainers.jorsn ];
```
