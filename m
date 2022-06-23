From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Three small improvements to ocamlPackages
Date: Thu, 23 Jun 2022 20:25:39 +0000
Message-ID: <178306.rc905433669@nixpkgs.nixlore.dev>
In-Reply-To: <178306.patch.57777e6d5623@nixpkgs.nixlore.dev>
References: <178306@nixpkgs.nixlore.dev> <178306.patch.57777e6d5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178306#discussion_r905433669
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
> @@ -10,14 +10,11 @@ buildDunePackage rec {
> [...]
>    minimalOCamlVersion = "4.03";
> -  useDune2 = true;
>  
>    buildInputs = [
>      dune-configurator
>    ];
>  
> -  doCheck = true;

doCheck = false; # prevent running slow benchmarks?
