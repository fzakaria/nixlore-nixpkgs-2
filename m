From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sat, 15 Jan 2022 08:36:00 +0000
Message-ID: <154155.rc785286302@nixpkgs.nixlore.dev>
In-Reply-To: <154155.r853528189@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.r853528189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785286302
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/yex-lang/derivation.nix b/pkgs/development/interpreters/yex-lang/derivation.nix
> @@ -0,0 +1,25 @@
> +{ lib, rustPlatform, pkgconfig, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "yex-lang-${version}";

Can we use pname + version (see #103997)?
