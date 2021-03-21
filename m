From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ATS2: add support for Darwin platform with a GCC toolchain
Date: Sun, 21 Mar 2021 04:11:58 +0000
Message-ID: <89283.rc598217653@nixpkgs.nixlore.dev>
In-Reply-To: <89283.patch.35bb5cc75b18@nixpkgs.nixlore.dev>
References: <89283@nixpkgs.nixlore.dev> <89283.patch.35bb5cc75b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283#discussion_r598217653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ats2/default.nix b/pkgs/development/compilers/ats2/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>      description = "Functional programming language with dependent types";
>      homepage    = "http://www.ats-lang.org";
>      license     = licenses.gpl3Plus;
> -    platforms   = platforms.linux;
> -    maintainers = with maintainers; [ thoughtpolice ttuegel bbarker ];
> +    platforms   = platforms.linux ++ platforms.darwin;

```suggestion
    platforms   = platforms.unix;
```
