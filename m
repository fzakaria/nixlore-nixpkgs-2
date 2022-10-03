From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-language-server: 2.4.1 -> 2.5.0
Date: Mon, 03 Oct 2022 15:04:31 +0000
Message-ID: <194221.rc985908058@nixpkgs.nixlore.dev>
In-Reply-To: <194221.patch.e04267a451a7@nixpkgs.nixlore.dev>
References: <194221@nixpkgs.nixlore.dev> <194221.patch.e04267a451a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194221#discussion_r985908058
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-14_x"}:

because of this all nodejs packages will change. That's ok we just should test they build at least.
