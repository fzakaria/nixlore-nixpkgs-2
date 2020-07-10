From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.89.0 -> 0.90.0
Date: Fri, 10 Jul 2020 15:34:30 +0000
Message-ID: <92829.c656738541@nixpkgs.nixlore.dev>
In-Reply-To: <92829@nixpkgs.nixlore.dev>
References: <92829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92829#issuecomment-656738541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay:


> Release 0.90.0:
> ===============
> core:
>  * Color profile tweaks
>  * Small signature improvements
>  * BBoxOutputDev: Fix calculation when type3 fonts are involved
>  * Fix potential crash when reading Forms
>  * Fix infinite loop in broken file
> 
> glib:
>  * Fix adding annots in rotated pages
>  * Add ability to reset forms
>  * Several fixes to the documentation
> 
> qt5:
>  * Make it clear we require Qt 5.5
>  * demo: Fix crash on broken files
>  * Small documentation improvements
> 
> utils:
>  * pdftoppm: Add option to set display profile
>  * pdftops: Add a -rasterize option with values always, never, or whenneeded
> 
> build system:
>  * Require cmake 3.5
>  * More modern cmake way to link against curl
