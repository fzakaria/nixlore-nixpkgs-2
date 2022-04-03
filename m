From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add a package for ble.sh
Date: Sun, 03 Apr 2022 09:23:41 +0000
Message-ID: <160857.rc841192670@nixpkgs.nixlore.dev>
In-Reply-To: <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev> <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857#discussion_r841192670
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchgit }:
> +stdenv.mkDerivation rec {
> +  pname = "blesh";
> +  version = "0.3.3"; 
> +
> +  src = fetchgit {

Could use `fetchFromGitHub`.
