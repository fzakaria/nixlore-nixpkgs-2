From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.mirage-unix:_4.0.1_=E2=86=92_5.0.?= =?utf-8?q?1;_mirage-crypto:_0.10.5_=E2=86=92_0.10.7?=
Date: Thu, 15 Sep 2022 13:32:53 +0000
Message-ID: <191157.rc971993029@nixpkgs.nixlore.dev>
In-Reply-To: <191157.rc971981568@nixpkgs.nixlore.dev>
References: <191157@nixpkgs.nixlore.dev> <191157.rc971981568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191157#discussion_r971993029
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-unix/default.nix b/pkgs/development/ocaml-modules/mirage-unix/default.nix
> @@ -2,11 +2,11 @@
>  
>  buildDunePackage rec {
>    pname = "mirage-unix";
> -  version = "4.0.1";
> +  version = "5.0.0";

> minimalOCamlVersion = "4.06";

https://github.com/mirage/mirage-unix/blob/main/mirage-unix.opam#L17

Is this necessary?
