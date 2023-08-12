From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sat, 12 Aug 2023 23:57:02 +0000
Message-ID: <248768.rc1292556797@nixpkgs.nixlore.dev>
In-Reply-To: <248768.patch.e19ba1c5dcdc@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev> <248768.patch.e19ba1c5dcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768#discussion_r1292556797
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -5,10 +5,21 @@ args@{
> [...]
>  , extraVersion ? ""
> +
> +# paperSize can be one of the following:
> +# - a string like "a4" or "letter", to set the page size for all programs
> +# - an attribute set like { dvipdfmx = "a4"; }, to set different page sizes
> +#   for different programs
> +# see tlmgr and $TEXMFROOT/tlpkg/TeXLive/TLPaper.pm for the supported programs
> +# and page sizes

Should go to the docs?
