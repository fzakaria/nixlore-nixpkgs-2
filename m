From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Wed, 02 Jun 2021 15:50:06 +0000
Message-ID: <125218.rc644097315@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc644085272@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc644085272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r644097315
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ptime, tyxml }:
> +
> +buildDunePackage (rec {
> +  pname = "junit";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {

Done.
