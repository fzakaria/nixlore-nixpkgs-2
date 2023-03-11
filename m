From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: add support for examples
Date: Sat, 11 Mar 2023 14:29:54 +0000
Message-ID: <220116.rc1133091361@nixpkgs.nixlore.dev>
In-Reply-To: <220116.rc1133089413@nixpkgs.nixlore.dev>
References: <220116@nixpkgs.nixlore.dev> <220116.rc1133089413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220116#discussion_r1133091361
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
> @@ -13,7 +13,7 @@ checking for entire option trees, it is only recommended for use in
>  submodules.
>  
>  ::: {#ex-freeform-module .example}
> -**Example: Freeform submodule**
> +### Freeform submodule

we could (and the parser will recognize it all the same), we just used three for visuals. any heading will work, including the headings with `=` or `-` underlines.
