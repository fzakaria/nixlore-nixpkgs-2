From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 19:37:16 +0000
Message-ID: <238456.rc1233366614@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233366614
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
> +        s/"gfl"/"lppl13c"/g       # https://www.ctan.org/license/gfl
> +        s/"gfsl"/"lppl13a"/g      # https://www.ctan.org/license/gfsl
> +        s/"gpl1?"/"gpl1Only"/g
> +        s/"gpl2\+"/"gpl2Plus"/g
> +        s/"gpl3\+"/"gpl3Plus"/g
> +        s/"lgpl"/"lgpl2"/g
> +        s/"lgpl2\.1"/"lgpl21"/g
> +        s/"lppl"/"lppl1"/g

I don't think "lppl" means version 1.0... but the text is ambiguous unfortunately https://ctan.org/license/lppl

(In fact, the package 12many has "lppl" license but the actual sources say "1.3a or later".)
