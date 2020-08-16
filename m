From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: add darwin to platforms
Date: Sun, 16 Aug 2020 08:03:12 +0000
Message-ID: <95513.rc471081111@nixpkgs.nixlore.dev>
In-Reply-To: <95513.rc471075647@nixpkgs.nixlore.dev>
References: <95513@nixpkgs.nixlore.dev> <95513.rc471075647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95513#discussion_r471081111
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
> @@ -21,6 +21,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://ngspice.sourceforge.net";
>      license = with licenses; [ bsd3 gpl2Plus lgpl2Plus ]; # See https://sourceforge.net/p/ngspice/ngspice/ci/master/tree/COPYING
>      maintainers = with maintainers; [ bgamari ];
> -    platforms = platforms.linux;
> +    platforms = with platforms; darwin ++ linux;

Thanks for the swift reply and improvement suggestion. I'm new to nix always keen to learn how things are done in an idiomatic way.
Change applied to PR.
