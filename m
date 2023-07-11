From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.camomile: add v2.0.0
Date: Tue, 11 Jul 2023 06:26:55 +0000
Message-ID: <242103.rc1259244641@nixpkgs.nixlore.dev>
In-Reply-To: <242103.r1523506747@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev> <242103.r1523506747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103#discussion_r1259244641
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camomile/1.2.0.nix b/pkgs/development/ocaml-modules/camomile/1.2.0.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml, cppo }:
> +
> +buildDunePackage rec {
> +  pname = "camomile";
> +  version = "1.0.2";
> +
> +  useDune2 = true;

Remove or change to `duneVersion = X`  where `X` is the actual version needed.
