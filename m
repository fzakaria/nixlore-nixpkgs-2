From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sun, 01 Oct 2023 17:46:18 +0000
Message-ID: <250805.rc1342166802@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.a06e07539eb2@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.a06e07539eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1342166802
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -1,42 +1,54 @@
>  # TeX Live {#sec-language-texlive}
>  
> -Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute `texlive`.
> +Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute `texlive`, with a few prebuilt environments exported at the top level, such as `texliveSmall`, `texliveFull`.
> +
> +Since release 23.11, `texlive` uses `.withPackages` to create environments, in line with other languages. The previous `texlive.combine` function is deprecated and will be removed in future releases.

Add examples of how to translate `combine` to `withPackages`.
