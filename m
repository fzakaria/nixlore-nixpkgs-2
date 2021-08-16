From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: add updateScript
Date: Mon, 16 Aug 2021 13:30:07 +0000
Message-ID: <134269.rc689539033@nixpkgs.nixlore.dev>
In-Reply-To: <134269.patch.ea5b4141ab78@nixpkgs.nixlore.dev>
References: <134269@nixpkgs.nixlore.dev> <134269.patch.ea5b4141ab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134269#discussion_r689539033
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -1,10 +1,11 @@
> [...]
> +, stdenv, writeScript, lib }:
>  let
>    version = "0.18.0";
>    owner = "erlang-ls";
>    repo = "erlang_ls";
>    deps = import ./rebar-deps.nix {
> -    inherit fetchHex fetchFromGitHub;
> +    inherit fetchHex fetchFromGitHub fetchgit;

small question, did you need fetchgit for testing ?
