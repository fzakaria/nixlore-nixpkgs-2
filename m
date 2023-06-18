From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 20:11:20 +0000
Message-ID: <238456.rc1233370668@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233370668
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
>    /^catalogue-version/s/[\#,:\(\)]//g
>    s/^catalogue-version_(.*)/  version = "\1";/p
>  
> +  /^catalogue-license/{
> +        # wrap licenses in quotes

The rest of the script uses 2 spaces for indentation.
