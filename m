From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: dirty fix to #94942
Date: Sat, 22 Aug 2020 22:15:40 +0000
Message-ID: <95060.rc475143774@nixpkgs.nixlore.dev>
In-Reply-To: <95060.rc475136837@nixpkgs.nixlore.dev>
References: <95060@nixpkgs.nixlore.dev> <95060.rc475136837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95060#discussion_r475143774
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -54,6 +54,11 @@ mkDerivation rec {
>      qtquickcontrols2
>      qtgraphicaleffects
>    ] ++ lib.optional stdenv.isDarwin qtmacextras;
> +  # Quick and dirty fix to https://github.com/NixOS/nixpkgs/issues/94952
> +  # and/or: https://github.com/NixOS/nixpkgs/issues/94905
> +  cmakeFlags = [

Ah, didn't look at that. That's fine then as it's only a temporary workaround. Thanks for the fix :)
