From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2ms: init at 2021-07-09
Date: Mon, 28 Aug 2023 07:13:19 +0000
Message-ID: <199993.rc1307003561@nixpkgs.nixlore.dev>
In-Reply-To: <199993.r1597614226@nixpkgs.nixlore.dev>
References: <199993@nixpkgs.nixlore.dev> <199993.r1597614226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199993#discussion_r1307003561
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oauth2ms/default.nix b/pkgs/tools/networking/oauth2ms/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {

Can we use the `finalAttrs` pattern?
