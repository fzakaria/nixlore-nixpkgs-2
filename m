From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 18:34:25 +0000
Message-ID: <250805.rc1337630272@nixpkgs.nixlore.dev>
In-Reply-To: <250805@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337630272
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5427,6 +5427,7 @@ with pkgs;
>  
>    # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
>    texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
> +  inherit (texlive.schemes) texliveBasic texliveContext texliveFull texliveGust texliveInfraonly texliveMedium texliveMinimal texliveSmall texliveTetex;

Can you comment, what is the philosophy behind using short names in global namespace?
