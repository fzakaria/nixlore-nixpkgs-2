From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Wed, 16 Jun 2021 15:48:51 +0000
Message-ID: <125427.rc652821826@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc652069476@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc652069476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r652821826
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,43 @@
> +{ newScope, lib, fetchFromGitHub, callPackage, buildDunePackage, atdgen, junit, qcheck-core, re, reason, reason-native }:
> +
> +let
> +  generic = (somePath:
> +    let
> +      prepkg = import somePath {

I fear that overriding the scope may not work properly…
