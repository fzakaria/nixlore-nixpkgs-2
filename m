From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 3
Date: Sun, 31 Oct 2021 14:30:00 +0000
Message-ID: <143870.rc739818974@nixpkgs.nixlore.dev>
In-Reply-To: <143870.rc739809288@nixpkgs.nixlore.dev>
References: <143870@nixpkgs.nixlore.dev> <143870.rc739809288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143870#discussion_r739818974
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pa_ounit/default.nix b/pkgs/development/ocaml-modules/pa_ounit/default.nix
> @@ -1,18 +1,18 @@
> -{ lib, buildOcaml, ocaml, fetchurl, ounit }:
> -
> -if lib.versionAtLeast ocaml.version "4.06"
> -then throw "pa_ounit is not available for OCaml ${ocaml.version}"
> -else

is it desired to change this to a single variable? because all do the exact same thing.
