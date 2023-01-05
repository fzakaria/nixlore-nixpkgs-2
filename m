From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.biniou:_1.2.1_=E2=86=92_1.2.2?=
Date: Thu, 05 Jan 2023 01:58:45 +0000
Message-ID: <208852.rc1062036652@nixpkgs.nixlore.dev>
In-Reply-To: <208852.patch.4067729af7cf@nixpkgs.nixlore.dev>
References: <208852@nixpkgs.nixlore.dev> <208852.patch.4067729af7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208852#discussion_r1062036652
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/biniou/default.nix b/pkgs/development/ocaml-modules/biniou/default.nix
> @@ -1,29 +1,21 @@
> [...]
> +{ lib, fetchurl, buildDunePackage, camlp-streams, easy-format }:
>  
>  buildDunePackage rec {
>    pname = "biniou";
> -  version = "1.2.1";
> +  version = "1.2.2";
>  
> -  useDune2 = true;

duneVersion = "2";
?
