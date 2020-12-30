From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Wed, 30 Dec 2020 03:46:19 +0000
Message-ID: <107784.rc549925494@nixpkgs.nixlore.dev>
In-Reply-To: <107784.rc549384040@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.rc549384040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r549925494
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
> @@ -10,10 +10,22 @@ sourcePerArch:
> [...]
>  , xorg
>  , libffi
> +, makeWrapper
> +, glib
> +, cairo
> +, cups
> +, gtk3
> +, enableGTK ? true

Updated.  I will squash the fixup commits later.
