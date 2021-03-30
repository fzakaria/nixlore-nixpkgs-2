From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Tue, 30 Mar 2021 16:55:26 +0000
Message-ID: <117955.rc604272191@nixpkgs.nixlore.dev>
In-Reply-To: <117955.rc603895202@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.rc603895202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r604272191
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, kernel }:
> +stdenv.mkDerivation rec {
> +  pname = "nullfs";
> +  version = "0.3-git";

using v3.0 - new commits only change readme
