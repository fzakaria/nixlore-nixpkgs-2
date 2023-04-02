From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.{bwd,_yuujinchou}:_2.0.0_?= =?utf-8?q?=E2=86=92_4.0.0?=
Date: Sun, 02 Apr 2023 14:06:41 +0000
Message-ID: <224370.rc1155318382@nixpkgs.nixlore.dev>
In-Reply-To: <224370.patch.da8413266703@nixpkgs.nixlore.dev>
References: <224370@nixpkgs.nixlore.dev> <224370.patch.da8413266703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224370#discussion_r1155318382
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yuujinchou/default.nix b/pkgs/development/ocaml-modules/yuujinchou/default.nix
> @@ -1,24 +1,41 @@
> -{ lib, fetchFromGitHub, buildDunePackage, qcheck-alcotest }:
> +{ lib, ocaml, fetchFromGitHub, buildDunePackage
> +, algaeff, bwd
> +, qcheck-alcotest
> +}:

```suggestion
{ lib
, ocaml
, fetchFromGitHub
, buildDunePackage
, algaeff
, bwd
, qcheck-alcotest
}:
```
