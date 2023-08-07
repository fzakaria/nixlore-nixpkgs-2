From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:02:39 +0000
Message-ID: <246923.rc1285771913@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285771913
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -17,13 +18,14 @@ in {
>          default = [ "share/man" ];
>          example = lib.literalExpression "[ \"share/man\" \"share/man/fr\" ]";
>          description = lib.mdDoc ''
> -          Change the manpath, i. e. the directories where
> -          {manpage}`man(1)`
> +          Change the paths included in MANPATH environment variable,

```suggestion
          Change the paths included in the MANPATH environment variable,
```
