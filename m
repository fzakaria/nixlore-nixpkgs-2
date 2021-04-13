From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] courier-prime: init at unstable-2019-12-05
Date: Tue, 13 Apr 2021 00:43:03 +0000
Message-ID: <119190.rc612046651@nixpkgs.nixlore.dev>
In-Reply-To: <119190.rc611621152@nixpkgs.nixlore.dev>
References: <119190@nixpkgs.nixlore.dev> <119190.rc611621152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119190#discussion_r612046651
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/courier-prime/default.nix b/pkgs/data/fonts/courier-prime/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Ah I see, you mean _not_ using `fetchFromGitHub`. What benefit does that provide? Would the project need to have any releases or tags for that to work? This project [doesn't have either](https://github.com/quoteunquoteapps/CourierPrime/releases).
