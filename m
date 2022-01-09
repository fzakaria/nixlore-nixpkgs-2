From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Sun, 09 Jan 2022 01:53:01 +0000
Message-ID: <146234.rc780725139@nixpkgs.nixlore.dev>
In-Reply-To: <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r780725139
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -22,8 +43,9 @@ stdenv.mkDerivation {
> [...]
>    meta = {
>      description = "The Forth implementation of the GNU project";
> -    homepage = "https://www.gnu.org/software/gforth/";
> +    homepage = "https://github.com/forthy42/gforth";
>      license = lib.licenses.gpl3;
>      platforms = lib.platforms.all;
>    };
> +

```suggestion
```
