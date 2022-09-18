From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Sun, 18 Sep 2022 02:05:29 +0000
Message-ID: <189873.rc973648916@nixpkgs.nixlore.dev>
In-Reply-To: <189873.patch.441730b4e8b1@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.patch.441730b4e8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r973648916
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grb/default.nix b/pkgs/applications/misc/grb/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "grb";
> +  version = "unstable-2022-07-02";

Reword commit:

`grb: init at unstable-2022-07-02`

`unstable-` is optional.
