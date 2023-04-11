From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-spa: init at 6.0.4
Date: Tue, 11 Apr 2023 07:56:44 +0000
Message-ID: <225696.rc1162437024@nixpkgs.nixlore.dev>
In-Reply-To: <225696.patch.187f6de08d26@nixpkgs.nixlore.dev>
References: <225696@nixpkgs.nixlore.dev> <225696.patch.187f6de08d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225696#discussion_r1162437024
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -217,6 +217,19 @@ in lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +        old: {
> +          nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ makeWrapper old.nodejs.pkgs.node-gyp-build ];
> +
> +          meta = with lib; nodePkgs."elm-spa".meta // {
> +            description = "A tool for building single page apps in Elm";
> +            homepage = "https://www.elm-spa.dev/";
> +            license = licenses.bsd3;
> +            maintainers = [ maintainers.ilyakooo0 ];

Let me know if you would like me to add myself there as well. But I'm more than happy to let you maintain this package yourself.
