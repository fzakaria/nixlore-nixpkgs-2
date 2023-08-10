From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Thu, 10 Aug 2023 09:48:40 +0000
Message-ID: <248155.rc1289865014@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1288995116@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1288995116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1289865014
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml-ng, pkg-config, protobuf }:

Alright. I did not specify any OCaml version in commit 90a0de189c1682ea50a9984c40817742cd73381f so I am not exactly sure how the correct version is handled except from the minimalOcamlVersion attribute though (in particular, I am not sure the package supports Ocaml 5).
