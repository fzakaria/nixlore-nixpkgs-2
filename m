From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: update noto-fonts-cjk-sans and noto-fonts-cjk-serif
Date: Sat, 06 May 2023 08:18:26 +0000
Message-ID: <230276.rc1186662693@nixpkgs.nixlore.dev>
In-Reply-To: <230276.patch.b7028fd6dc03@nixpkgs.nixlore.dev>
References: <230276@nixpkgs.nixlore.dev> <230276.patch.b7028fd6dc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230276#discussion_r1186662693
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -154,15 +154,15 @@ rec {
> [...]
>  
>    noto-fonts-cjk-serif = mkNotoCJK {
>      typeface = "Serif";
> -    version = "2.000";
> -    rev = "9f7f3c38eab63e1d1fddd8d50937fe4f1eacdb1d";
> -    sha256 = "sha256-1w66Ge7DZjbONGhxSz69uFhfsjMsDiDkrGl6NsoB7dY=";
> +    version = "2.001";
> +    rev = "Serif2.001";

```suggestion
    rev = "Serif${version}";
```
