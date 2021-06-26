From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_5.chicken: check the binaryVersion
Date: Sat, 26 Jun 2021 16:51:52 +0000
Message-ID: <128202.rc659191869@nixpkgs.nixlore.dev>
In-Reply-To: <128202.patch.b8d24ec7a1ed@nixpkgs.nixlore.dev>
References: <128202@nixpkgs.nixlore.dev> <128202.patch.b8d24ec7a1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128202#discussion_r659191869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -46,10 +45,14 @@ stdenv.mkDerivation {
> [...]
> +  '';
>  
>    meta = {
> -    homepage = "http://www.call-cc.org/";
> +    homepage = "https://call-cc.org/";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ corngood ];
>      platforms = lib.platforms.linux ++ lib.platforms.darwin; # Maybe other Unix

```suggestion
    platforms = lib.platforms.unix;
```
