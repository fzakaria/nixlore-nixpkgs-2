From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Wed, 19 Oct 2022 08:30:56 +0000
Message-ID: <196290.rc999119472@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc998780240@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc998780240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r999119472
X-GitHub-Login: magnetophon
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

@winterqt I'm the person that suggested having 2 Ardour versions at the same time and as far as I'm concerned, we only need Ardour6 for a limited amount of time, say a few months to max a year.
So if it's too much of a hassle to deduplicate the code, I'd say: don't bother.
