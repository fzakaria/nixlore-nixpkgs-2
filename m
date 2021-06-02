From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Wed, 02 Jun 2021 12:49:57 +0000
Message-ID: <125218.rc643929005@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643402573@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643402573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643929005
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ptime, tyxml }:
> +
> +let
> +  shared = (import ./shared.nix) { inherit lib fetchFromGitHub; };
> +in

I understand you want junit_alcotest, junit_ounit to inherit data from junit (default.nix). But I'm not sure of implementation method for this. This might be obvious to you but I'm not there yet. Would be nice if you provided some example of how to do this.
