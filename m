From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Sat, 30 Apr 2022 13:38:53 +0000
Message-ID: <171019.rc862356762@nixpkgs.nixlore.dev>
In-Reply-To: <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r862356762
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -34,7 +49,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>      homepage = "http://coccinelle.lip6.fr/";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl2Plus;

`coccinelle` does not allow distribution under the terms of a later GPL version.

```suggestion
    license = lib.licenses.gpl2Only;
```
