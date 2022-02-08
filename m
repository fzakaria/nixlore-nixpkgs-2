From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update elpi 1.14
Date: Tue, 08 Feb 2022 20:00:26 +0000
Message-ID: <158612.rc802010720@nixpkgs.nixlore.dev>
In-Reply-To: <158612.patch.c105a127a6a7@nixpkgs.nixlore.dev>
References: <158612@nixpkgs.nixlore.dev> <158612.patch.c105a127a6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158612#discussion_r802010720
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -6,20 +6,21 @@ with builtins; with lib; let
> [...]
> -    { case = "8.15"; out = "1.12.1"; }
> +    { case = "8.15"; out = "1.13.0"; }
>      { case = "8.14"; out = "1.11.2"; }
>      { case = "8.13"; out = "1.11.1"; }
>      { case = "8.12"; out = "1.8.3_8.12"; }
>      { case = "8.11"; out = "1.6.3_8.11"; }
>    ] null;
> +  release."1.13.0".sha256     = "";

```
error: hash mismatch in fixed-output derivation '/nix/store/cby1x8ig2zznvzhjcf9q48g5plmsfplx-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-BZPVL8ymjrE9kVGyf6bpc+GA2spS5JBpkUtZi04nPis=
