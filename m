From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exprtk: init at 2021-12-31
Date: Thu, 26 Jan 2023 02:40:05 +0000
Message-ID: <212655.rc1087387455@nixpkgs.nixlore.dev>
In-Reply-To: <212655.patch.556a5f80714a@nixpkgs.nixlore.dev>
References: <212655@nixpkgs.nixlore.dev> <212655.patch.556a5f80714a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212655#discussion_r1087387455
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exprtk/default.nix b/pkgs/development/libraries/exprtk/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  pname = "exprtk";
> +  version = "2021-12-31";

Should be unstable-2021-12-31
