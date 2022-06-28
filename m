From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 14:34:31 +0000
Message-ID: <179425.rc908561566@nixpkgs.nixlore.dev>
In-Reply-To: <179425.r1021858087@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.r1021858087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908561566
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/phylactery/default.nix b/pkgs/servers/phylactery/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromSourcehut, go }:
> +
> +stdenv.mkDerivation rec {

Use `buildGoModule`, see [the docs](https://nixos.org/manual/nixpkgs/unstable/#sec-language-go).
