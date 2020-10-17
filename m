From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2019 -> 2020
Date: Sat, 17 Oct 2020 15:36:13 +0000
Message-ID: <100121.rc506954703@nixpkgs.nixlore.dev>
In-Reply-To: <100121.patch.10438ba4faae@nixpkgs.nixlore.dev>
References: <100121@nixpkgs.nixlore.dev> <100121.patch.10438ba4faae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100121#discussion_r506954703
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -14,78 +14,26 @@
> [...]
> -        name = "xdvipdfm-fix.patch";
> -        url = "https://www.tug.org/svn/texlive/trunk/Build/source/texk/dvipdfm-x/spc_dvips.c?view=patch&r1=52765&r2=52764&pathrev=52765";
> -        sha256 = "0qvrc7yxhbl5f4g340z8aql388bwib0m2gxd473skbmviy5bjr3f";
> -        stripLen = 2;
> -      })
> -    ];
> -
>      # remove when removing synctex-missing-header.patch

Think this should've been removed before, per:comment?
