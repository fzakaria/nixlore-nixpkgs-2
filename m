From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.camomile: add v2.0.0
Date: Fri, 22 Sep 2023 08:47:16 +0000
Message-ID: <242103.rc1334087334@nixpkgs.nixlore.dev>
In-Reply-To: <242103.rc1259244145@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev> <242103.rc1259244145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103#discussion_r1334087334
X-GitHub-Login: wegank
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

The filename is wrong.
