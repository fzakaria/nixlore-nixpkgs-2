From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 12:55:25 +0000
Message-ID: <136637.rc711031448@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711004282@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711004282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711031448
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -      --replace "$newdirs documentation" "$newdirs" \
> -      --replace documentation Solaris
> -
> -    substituteInPlace sea/src/DEF_grammar_lex.l \
> -      --replace "ifndef FLEX_BETA" "if (YY_FLEX_MAJOR_VERSION <= 2) && (YY_FLEX_MINOR_VERSION < 6)"
> -    ./autostuff
> -  '';
> +      --replace "$newdirs documentation" "$newdirs"

this is patched upstream master https://gitlab.lip6.fr/vlsi-eda/alliance/-/commit/720e37e77c3dd04e91345c232bfb12d00b1d1539
