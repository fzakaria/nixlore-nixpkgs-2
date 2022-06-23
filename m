From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 23 Jun 2022 14:08:31 +0000
Message-ID: <178507.rc905069417@nixpkgs.nixlore.dev>
In-Reply-To: <178507.rc904200710@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.rc904200710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r905069417
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -0,0 +1,63 @@
> +{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, nodejs-16_x, yarn, bash, fixup_yarn_lock }:
> +
> +stdenv.mkDerivation rec {

`asar` was already there, I should have searched it better...
