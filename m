From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 07:48:25 +0000
Message-ID: <175670.rc886420217@nixpkgs.nixlore.dev>
In-Reply-To: <175670.patch.31194524277d@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.patch.31194524277d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r886420217
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -62,6 +63,7 @@ buildDunePackage {
>      then [
>        base
>        (if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0)
> +      csexp # lib.versionAtLeast version "0.22.4"

Why is this a comment?
