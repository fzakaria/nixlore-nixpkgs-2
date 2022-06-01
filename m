From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 01 Jun 2022 00:38:04 +0000
Message-ID: <175649.rc886232213@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc886176057@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc886176057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886232213
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -312,6 +317,7 @@ else let
>  
>        userHook = config.stdenv.userHook or null;
>        __ignoreNulls = true;
> +      inherit __structuredAttrs;
>  
>        inherit strictDeps;

thanks
