From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sat, 23 Sep 2023 19:41:08 +0000
Message-ID: <250805.rc1335059209@nixpkgs.nixlore.dev>
In-Reply-To: <250805.rc1306712377@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.rc1306712377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1335059209
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -10,6 +10,9 @@
>  , libfaketime, asymptote, biber-ms, makeFontsConf
>  , useFixedHashes ? true
>  , recurseIntoAttrs
> +, extraName ? "combined-infraonly"
> +, extraOutputsToInstall ? [ "man" ]
> +, requiredTeXPackages ? (ps: [ ps.scheme-infraonly ])

Changed my mind drastically.
