From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Wed, 01 Feb 2023 16:51:48 +0000
Message-ID: <213256.rc1093487459@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1093487459
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/README.md b/nixos/doc/manual/manpages/README.md
> @@ -0,0 +1,55 @@
> +# NixOS manpages
> +
> +This is the collection of NixOS manpages, excluding `configuration.nix(5)`.
> +
> +Man pages are written in [`mdoc(7)` format](https://mandoc.bsd.lv/man/mdoc.7.html) and should be portable between mandoc and groff for rendering (though minor differences may occur, mandoc and groff seem to have slightly different spacing rules.)
> +
> +Being written in `mdoc` these manpages use semantic markup. This file is provides a guideline on where to apply which of the semantic elements of `mdoc`.

```suggestion
Being written in `mdoc` these manpages use semantic markup. This file provides a guideline on where to apply which of the semantic elements of `mdoc`.
```
