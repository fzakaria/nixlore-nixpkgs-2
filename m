From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 19:13:08 +0000
Message-ID: <125218.rc643413348@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643402573@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643402573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643413348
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

Made some changes. But I'm not sure if it fits what you mean. Still trying to figure it out.
