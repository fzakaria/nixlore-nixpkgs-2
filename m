From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pure-splitmix: init at 0.3
Date: Wed, 20 Apr 2022 08:00:22 +0000
Message-ID: <169405.rc853841947@nixpkgs.nixlore.dev>
In-Reply-To: <169405.rc853827003@nixpkgs.nixlore.dev>
References: <169405@nixpkgs.nixlore.dev> <169405.rc853827003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169405#discussion_r853841947
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pure-splitmix/default.nix b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchFromGitHub, buildDunePackage }:
> +
> +buildDunePackage rec {
> +  pname = "pure-splitmix";
> +  version = "0.3";
> +
> +  src = final.fetchFromGitHub {

Sorry, this was copied from my overlays :sweat_smile:
