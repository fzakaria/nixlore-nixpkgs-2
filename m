From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 18:01:20 +0000
Message-ID: <109553.rc558986224@nixpkgs.nixlore.dev>
In-Reply-To: <109553.rc558983505@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.rc558983505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558986224
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -23,6 +23,11 @@ let
>                  wrapProgram $out/bin/elm \
>                    --prefix PATH ':' ${lib.makeBinPath [ nodejs ]}
>                '';
> +
> +              description = "A delightful language for reliable webapps.";

This is taken from https://elm-lang.org/ - I'm not sure if it makes sense to change this.
