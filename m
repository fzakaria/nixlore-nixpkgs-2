From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Wed, 08 Jun 2022 13:52:28 +0000
Message-ID: <176565.rc892411197@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc892374570@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc892374570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r892411197
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, pkgs
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +    pname = "gmqcc";

This should be resolved now :D
