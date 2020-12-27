From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Sun, 27 Dec 2020 21:26:46 +0000
Message-ID: <102398.rc549165438@nixpkgs.nixlore.dev>
In-Reply-To: <102398.rc549152085@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.rc549152085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r549165438
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -222,7 +226,8 @@ stdenv.mkDerivation rec {
>  
>      sed -e "s|run('latex|run('${texlive}/bin/latex|g" \
>          -e "s|cmd = 'dvipng'|cmd = '${texlive}/bin/dvipng'|g" \
> -        -i "filters/latex/latex2png.py"
> +        -e "s|cmd = 'dvisvgm'|cmd = '${texlive}/bin/dvipng'|g" \

Oops, copy paste error
