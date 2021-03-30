From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Tue, 30 Mar 2021 14:24:43 +0000
Message-ID: <117955.rc604145886@nixpkgs.nixlore.dev>
In-Reply-To: <117955.rc603895202@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.rc603895202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r604145886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, kernel }:
> +stdenv.mkDerivation rec {
> +  pname = "nullfs";
> +  version = "0.3-git";

Then we need to name it unstable-XXXX-XX-XX where XXXX-XX-XX is the date of the commit.
