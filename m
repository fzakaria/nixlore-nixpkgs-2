From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: init at v1.0
Date: Sat, 23 Jul 2022 12:16:31 +0000
Message-ID: <182571.rc928117007@nixpkgs.nixlore.dev>
In-Reply-To: <182571.patch.778a5c2499b4@nixpkgs.nixlore.dev>
References: <182571@nixpkgs.nixlore.dev> <182571.patch.778a5c2499b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182571#discussion_r928117007
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, pkgs, stdenv, fetchFromGitHub }:
> +let
> +  pname = "hedgedoc-cli";
> +  version = "1.0";

You don't need the let block. You can put those inside `mkDerivation` and use `stdenv.mkDerivation rec {` to make them available in src.
