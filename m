From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Fri, 25 Dec 2020 23:51:54 +0000
Message-ID: <107553.rc548923369@nixpkgs.nixlore.dev>
In-Reply-To: <107553.patch.3c8981ee8bc1@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev> <107553.patch.3c8981ee8bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#discussion_r548923369
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -145,7 +145,7 @@ let
>  
>      buildPhase = args.buildPhase or ''
>        runHook preBuild
> -
> +    '' + ''

Is this intentional?
