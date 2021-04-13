From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] courier-prime: init at unstable-2019-12-05
Date: Tue, 13 Apr 2021 13:11:28 +0000
Message-ID: <119190.rc612432421@nixpkgs.nixlore.dev>
In-Reply-To: <119190.rc611621152@nixpkgs.nixlore.dev>
References: <119190@nixpkgs.nixlore.dev> <119190.rc611621152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119190#discussion_r612432421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/courier-prime/default.nix b/pkgs/data/fonts/courier-prime/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

> What benefit does that provide?

It is less complex and if you are just copying files you don't need a full blown stdenv.

> Would the project need to have any releases or tags for that to work?

You are not using one right now, so no.
