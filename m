From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 23:24:31 +0000
Message-ID: <196290.rc998794636@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc998780240@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc998780240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998794636
X-GitHub-Login: winterqt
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

Might be better make a common derivation with these parameters, so none of this is duplicated -- assuming the build process etc stays the same.

Would also help deduplication of these formatting changes.
