From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 2.3.4 -> 2.3.5
Date: Sat, 12 Dec 2020 17:12:12 +0000
Message-ID: <106731.rc541673918@nixpkgs.nixlore.dev>
In-Reply-To: <106731.patch.57f858d61e65@nixpkgs.nixlore.dev>
References: <106731@nixpkgs.nixlore.dev> <106731.patch.57f858d61e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106731#discussion_r541673918
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -56,16 +56,16 @@ buildPythonPackage rec {
> [...]
>      substituteInPlace setup.cfg \
> -      --replace "blis>=0.4.0,<0.5.0" "blis>=0.4.0,<1.0" \
> +      --replace "blis>=0.4.0,<0.8.0" "blis>=0.4.0,<1.0" \
>        --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<3.0" \
>        --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<2.0" \
>        --replace "srsly>=1.0.2,<1.1.0" "srsly>=1.0.2,<3.0" \
> -      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
> +      --replace "thinc>=7.4.1,<7.5.0" "thinc>=7.4.1,<8"

If you're relaxing dependencies, would it make sense to just change them to e.g. ``blis`` vs ``blis>=0.4.0...``?
