From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Mon, 03 May 2021 19:18:18 +0000
Message-ID: <120930.rc625308848@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc623256513@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc623256513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r625308848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -112,24 +170,42 @@ in stdenv.mkDerivation rec {
> [...]
>        n=''${iconname//[^0-9]/}
>        size=$n"x"$n
>        install -Dm644 ./palemoon/branding/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png
>      done
> +
> +    # Remove unneeded SDK data from installation
> +    # TODO: move to a separate output?
> +    rm -rf $out/{include,share/idl,lib/palemoon-devel-${version}}



> One thing I don't understand is why we are helping a hostile distro that has been mutually decided to not be official.

They were still very upset about that event? Hey, we still not merged that piece of code in years, and after one of our developers registered to their forum in order to take useful advice about packaging and legal issues, and they still treat us as hostiles?

They are very temperamental indeed!
