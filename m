From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magic-enum: init at 0.8.2
Date: Sun, 05 Feb 2023 12:21:03 +0000
Message-ID: <214537.rc1096675704@nixpkgs.nixlore.dev>
In-Reply-To: <214537.patch.9b668e0734a0@nixpkgs.nixlore.dev>
References: <214537@nixpkgs.nixlore.dev> <214537.patch.9b668e0734a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214537#discussion_r1096675704
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/magic-enum/default.nix b/pkgs/development/libraries/magic-enum/default.nix
> @@ -0,0 +1,22 @@
> +{ fetchFromGitHub, lib, stdenv, cmake }:
> +stdenv.mkDerivation rec{

Use `nixpkgs-fmt` or any format tool you like to make it look better.
