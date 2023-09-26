From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 18:35:41 +0000
Message-ID: <250805.rc1337631449@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337631449
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -1,52 +1,108 @@
> [...]
> +
> +### texlive.combine backward compatibility
> +, __extraName ? "combined"
> +, __extraVersion ? ""
> +# emulate the old texlive.combine (e.g. add man pages to main output)
> +, __combine ? false
> +# adjust behavior further if called from the texlive.combine wrapper
> +, __fromCombineWrapper ? false

What does the `__` convey here?
