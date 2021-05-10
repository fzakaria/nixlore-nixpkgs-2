From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-instrument: fix build
Date: Mon, 10 May 2021 10:14:49 +0000
Message-ID: <122329.rc629238687@nixpkgs.nixlore.dev>
In-Reply-To: <122329.rc629165276@nixpkgs.nixlore.dev>
References: <122329@nixpkgs.nixlore.dev> <122329.rc629165276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122329#discussion_r629238687
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-instrument/default.nix b/pkgs/development/compilers/elm/packages/elm-instrument/default.nix
> @@ -14,6 +14,7 @@ mkDerivation {
>      rev = "63e15bb5ec5f812e248e61b6944189fa4a0aee4e";
>      fetchSubmodules = true;
>    };
> +  patches = [ ./update-optparse-applicative.patch ];

it's preferable because it makes it much easier to track if the patch is still necessary in the future.
