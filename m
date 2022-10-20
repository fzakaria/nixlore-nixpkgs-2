From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Thu, 20 Oct 2022 00:19:57 +0000
Message-ID: <196290.rc1000034902@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc998780240@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc998780240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1000034902
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -156,16 +156,16 @@ stdenv.mkDerivation rec {
>      # wscript does not install these for some reason
>      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
>        -t "$out/share/mime/packages"
> -    install -vDm 644 "build/gtk2_ardour/ardour6.desktop" \
> +    install -vDm 644 "build/gtk2_ardour/ardour7.desktop" \

I've applied this suggestion to `default.nix` instead, which should help make updating ardour more trivial in the future.

As @magnetophon notes, I've left `6.nix` alone as it's likely to be removed in the not-too-distant future.
