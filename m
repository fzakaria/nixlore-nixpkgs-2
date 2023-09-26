From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.camomile: add v2.0.0
Date: Tue, 26 Sep 2023 05:35:19 +0000
Message-ID: <242103.rc1336645720@nixpkgs.nixlore.dev>
In-Reply-To: <242103.rc1335761400@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev> <242103.rc1335761400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103#discussion_r1336645720
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camomile/1.0.2.nix b/pkgs/development/ocaml-modules/camomile/1.0.2.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml, cppo }:
> +
> +buildDunePackage rec {
> +  pname = "camomile";
> +  version = "1.0.2";
> +
> +  duneVersion = "2";

It used to build fine with the default version of dune.
