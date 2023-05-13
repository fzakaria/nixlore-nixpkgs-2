From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 20:54:26 +0000
Message-ID: <227803.rc1193036481@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1174680539@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1174680539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1193036481
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -311,5 +336,3 @@ in (buildEnv {
>    ''
>    ;
>  }).overrideAttrs (_: { allowSubstitutes = true; })
> -# TODO: make TeX fonts visible by fontconfig: it should be enough to install an appropriate file
> -#       similarly, deal with xe(la)tex font visibility?

Fontconfig issue fixed in #228196
