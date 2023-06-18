From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 19:40:00 +0000
Message-ID: <238456.rc1233367031@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233367031
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
> +        s/"apache2"/"asl20"/g
> +        s/"artistic"/"artistic1"/g
> +        s/"bsd"/"bsd3"/g          # license text does not match exactly, but is pretty close
> +        s/"bsd4"/"bsdOriginal"/g
> +        s/"collection"//g         # used for the empty collection metapackages
> +        s/"fdl"/"fdl13Only"/g
> +        s/"gfl"/"lppl13c"/g       # https://www.ctan.org/license/gfl
> +        s/"gfsl"/"lppl13a"/g      # https://www.ctan.org/license/gfsl

You should probably create two new licenses, since they both have additional clauses.
