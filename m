From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Mon, 04 Jul 2022 19:37:49 +0000
Message-ID: <180067.rc913242391@nixpkgs.nixlore.dev>
In-Reply-To: <180067.rc913194669@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.rc913194669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913242391
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -342,19 +356,6 @@ else let
>        outputHashAlgo = attrs.outputHashAlgo or "sha256";
>        outputHashMode = attrs.outputHashMode or "recursive";
>      } // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> -      cmakeFlags =

Yes it used to be
