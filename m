From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Mon, 30 May 2022 07:49:43 +0000
Message-ID: <174985.rc884522688@nixpkgs.nixlore.dev>
In-Reply-To: <174985.patch.d29cd82bfb40@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev> <174985.patch.d29cd82bfb40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#discussion_r884522688
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -212,6 +212,31 @@ in lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +            }
> +          '';
> +
> +          meta = with lib; nodePkgs."elm-pages".meta // {
> +            description = "A statically typed site generator for Elm.";
> +            homepage = "https://github.com/dillonkearns/elm-pages";
> +            license = licenses.bsd3;
> +            maintainers = [ maintainers.turbomack ];

don't you want to also add yourself as a maintainer?
